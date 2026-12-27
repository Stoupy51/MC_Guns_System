""" The teddy bear and the move that follows: the box leaves, stays away, arrives elsewhere and is announced. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....core.feedback import ZombiesFeedback
from ....helpers import MGS_TAG
from .flight import ARRIVE, LAUNCH_TICK, LEAVE, SLAM_TICK
from .shared import (
	BEAM_STRETCH,
	INTERACTION_LIFT,
	PULL_DROP,
	box_offset,
	box_transformation,
	per_roll,
)

# Constants
BEAR_TICKS: int = 30
""" Bear visible before the box leaves. """
BEAR_RISE_TICKS: int = 80
""" It rises out of the box, which only sways during that time. """
AWAY_TICKS: int = 100
""" 5 seconds without a box. """


# Functions
def write_mystery_box_move() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## The move counts down. A flight shows its first frame when it starts, and the box is gone or landed one tick after the last.
	arrive: int = len(ARRIVE.heights)
	gone: int = arrive + AWAY_TICKS
	leave: int = gone + len(LEAVE.heights)

	## Only the box in use, not the temporary Fire Sale boxes. The spot is its centre.
	parts: str = f"@e[tag={ns}.mb_presence,tag=!{ns}.mb_temp,tag=!{ns}.mb_beam]"
	beam: str = f"@e[tag={ns}.mb_beam,tag=!{ns}.mb_temp]"
	spot: str = f"as @n[tag={ns}.mystery_box_active] at @s positioned ~ ~-{INTERACTION_LIFT} ~"

	## Teddy bear: the box moves (Black Ops style). Run as the active box's display.
	write_versioned_function("zombies/mystery_box/show_bear_result", f"""
# Only the display tagged mb_bear moves, so other pulls are untouched.
tag @s add {ns}.mb_bear

# Only the destination's grayed crate goes, once it is known (move_anim_transition).

loot replace entity @s contents loot {ns}:i/teddy_bear
{per_roll(lambda roll: f"data merge entity @s {{transformation:{box_transformation(roll, (0.0, 1.25 - PULL_DROP, 0.0), scale=0.75)}}}")}

# The moving box eats the pull: refund the buyer.
scoreboard players operation #this_buyer {ns}.data = @s {ns}.mb.buyer
scoreboard players operation #this_paid {ns}.data = @s {ns}.mb.paid
execute as @a[scores={{{ns}.zb.in_game=1}}] if score @s {ns}.mb.pid = #this_buyer {ns}.data run scoreboard players operation @s {ns}.zb.points += #this_paid {ns}.data

# The move kills this display once it has risen.
scoreboard players set #mb_move_timer {ns}.data {leave + BEAR_TICKS}

tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{{"text":"The Mystery Box is moving!","color":"yellow","bold":true}}]
{ZombiesFeedback.zb_sound('box_bye_bye')}
""")

	write_versioned_function("zombies/mystery_box/move_anim_tick", f"""
scoreboard players remove #mb_move_timer {ns}.data 1

execute if score #mb_move_timer {ns}.data matches {leave} run function {ns}:v{version}/zombies/mystery_box/move_anim_leave
execute if score #mb_move_timer {ns}.data matches {gone + 1}..{leave} run function {ns}:v{version}/zombies/mystery_box/move_anim_leave_step

execute if score #mb_move_timer {ns}.data matches {gone} run kill {parts}
execute if score #mb_move_timer {ns}.data matches {gone} run kill {beam}
execute if score #mb_move_timer {ns}.data matches {gone} {spot} run function {ns}:v{version}/zombies/mystery_box/lightning
execute if score #mb_move_timer {ns}.data matches {gone} {spot} run {ZombiesFeedback.zb_sound('box_poof')}
# A Fire Sale that ended while this bear was the last pull finishes its cleanup now.
execute if score #mb_move_timer {ns}.data matches {gone} if score #mb_fs_cleanup_pending {ns}.data matches 1 unless entity @e[tag={ns}.mb_display] run function {ns}:v{version}/zombies/mystery_box/fire_sale_cleanup

execute if score #mb_move_timer {ns}.data matches {arrive} run function {ns}:v{version}/zombies/mystery_box/move_anim_transition
execute if score #mb_move_timer {ns}.data matches 1..{arrive - 1} run function {ns}:v{version}/zombies/mystery_box/move_anim_arrive_step
execute if score #mb_move_timer {ns}.data matches 0 run function {ns}:v{version}/zombies/mystery_box/move_anim_land
""")

	write_versioned_function("zombies/mystery_box/move_anim_leave", f"""
# Its light goes out, as in Black Ops.
execute as {beam} run data merge entity @s {{start_interpolation:0,interpolation_duration:5,transformation:{{scale:[0.001f,{BEAM_STRETCH}f,0.001f]}}}}

# The flight begins with the lid open and tells how far it is, from where it is closed.
execute as @e[tag={ns}.mb_lid,tag=!{ns}.mb_temp] run function {ns}:v{version}/zombies/mystery_box/lid_close
data modify storage {ns}:temp mb_flight set value {LEAVE.frames()}
execute as {parts} run function {ns}:v{version}/zombies/mystery_box/take_off

execute as @e[tag={ns}.mb_bear] run data merge entity @s {{teleport_duration:5}}
execute {spot} run {ZombiesFeedback.zb_sound('box_disappear')}
execute {spot} run {ZombiesFeedback.zb_sound('box_woosh')}
""")

	# The bear goes up along the box's own up, which is down for a box upside down.
	for name, step in (("rise_slow", 0.06), ("rise_fast", 0.18)):
		write_versioned_function(f"zombies/mystery_box/{name}", per_roll(lambda roll, step=step: f"tp @s {box_offset(roll, 0.0, step, 0.0)}"))
	risen: int = leave - BEAR_RISE_TICKS
	faster: int = leave - BEAR_RISE_TICKS // 2
	write_versioned_function("zombies/mystery_box/move_anim_leave_step", f"""
execute if score #mb_move_timer {ns}.data matches {faster}..{leave} as @e[tag={ns}.mb_bear] at @s run function {ns}:v{version}/zombies/mystery_box/rise_slow
execute if score #mb_move_timer {ns}.data matches {risen}..{faster - 1} as @e[tag={ns}.mb_bear] at @s run function {ns}:v{version}/zombies/mystery_box/rise_fast
execute if score #mb_move_timer {ns}.data matches {risen - 1} run kill @e[tag={ns}.mb_bear]

function {ns}:v{version}/zombies/mystery_box/fly

# Under the box as it shoots up.
execute if score #mb_move_timer {ns}.data matches ..{leave - LAUNCH_TICK} {spot} run particle minecraft:large_smoke ~ ~ ~ 0.3 0.5 0.3 0.02 2 force @a[distance=..48]
""")

	## The crate and its lid stay on their spot: a flight only moves what is drawn, one frame a tick.
	write_versioned_function("zombies/mystery_box/fly", f"""
execute as {parts} run function {ns}:v{version}/zombies/mystery_box/fly_place
execute as @e[tag={ns}.mb_base,tag=!{ns}.mb_temp] run data modify entity @s transformation.right_rotation set from storage {ns}:temp mb_flight[0].crate
execute as @e[tag={ns}.mb_lid,tag=!{ns}.mb_temp] run data modify entity @s transformation.right_rotation set from storage {ns}:temp mb_flight[0].lid
data remove storage {ns}:temp mb_flight[0]
""")
	write_versioned_function("zombies/mystery_box/fly_place", per_roll(
		lambda roll: f"data modify entity @s transformation.translation set from storage {ns}:temp mb_flight[0].places[{roll}]"
	))
	## Run as the crate or the lid. Only a box that stands goes up.
	write_versioned_function("zombies/mystery_box/take_off", f"""
data merge entity @s {{interpolation_duration:1}}

# Sodium looks for it in its width and height, and without them hides it in the sky when its spot is out of sight.
execute if score @s {ns}.mb.roll matches 0 run data merge entity @s {{width:3f,height:36f}}
""")

	write_versioned_function("zombies/mystery_box/move_anim_transition", f"""
function {ns}:v{version}/zombies/mystery_box/move_active_position

# Before placing the chest, or it would spawn at the hidden -512 offset.
function {ns}:v{version}/zombies/mystery_box/sync_interaction_visibility

# A Fire Sale that started since the pull already has a box there.
execute at @n[tag={ns}.mystery_box_active] if entity @n[tag={ns}.mb_temp,distance=..3] run return run function {ns}:v{version}/zombies/mystery_box/move_into_sale_box

# The arriving chest must not land on a grayed crate; refresh_disabled rebuilds the set on landing.
execute as @n[tag={ns}.mystery_box_active] at @s run kill @e[tag={ns}.mb_disabled,distance=..3]

# In the sky at once, and without its light until it has landed.
execute {spot} run function {ns}:v{version}/zombies/mystery_box/summon_presence {{extra_tags:""}}
execute as {beam} run data merge entity @s {{transformation:{{scale:[0.001f,{BEAM_STRETCH}f,0.001f]}}}}
data modify storage {ns}:temp mb_flight set value {ARRIVE.frames()}
function {ns}:v{version}/zombies/mystery_box/fly
execute as {parts} run function {ns}:v{version}/zombies/mystery_box/take_off

execute {spot} run function {ns}:v{version}/zombies/mystery_box/lightning
execute at @n[tag={ns}.mystery_box_active] run particle minecraft:end_rod ~ ~3 ~ 0.1 2 0.1 0.05 20 force @a[distance=..64]
execute as @n[tag={ns}.mystery_box_active] at @s run {ZombiesFeedback.zb_sound('box_poof')}
""")
	## Run at the new active box: its sale box becomes the permanent one, and the spot left behind gets a sale box.
	write_versioned_function("zombies/mystery_box/move_into_sale_box", f"""
tag @e[tag={ns}.mb_temp,distance=..3] remove {ns}.mb_temp
execute if score #zb_fire_sale_timer {ns}.data matches 1.. as @e[tag={ns}.mystery_box_pos] at @s unless entity @e[tag={ns}.mb_presence,distance=..3] positioned ~ ~-{INTERACTION_LIFT} ~ run function {ns}:v{version}/zombies/mystery_box/summon_presence {{extra_tags:',"{ns}.mb_temp"'}}

# move_anim_tick lands it on this same tick.
execute {spot} run function {ns}:v{version}/zombies/mystery_box/slam
scoreboard players set #mb_move_timer {ns}.data 0
""")

	write_versioned_function("zombies/mystery_box/move_anim_arrive_step", f"""
function {ns}:v{version}/zombies/mystery_box/fly
execute if score #mb_move_timer {ns}.data matches {arrive - SLAM_TICK} {spot} run function {ns}:v{version}/zombies/mystery_box/slam
""")
	## Run at the centre of the box as it hits the ground, a few ticks before its lid is still.
	write_versioned_function("zombies/mystery_box/slam", f"""
function {ns}:v{version}/zombies/mystery_box/lightning
{ZombiesFeedback.zb_sound('box_land')}
""")

	write_versioned_function("zombies/mystery_box/move_anim_land", f"""
execute as {parts} run data merge entity @s {{width:0f,height:0f}}

# The light comes back as a flare half a second after the lightning, which it would hide, until lightning_end.
execute as {beam} run data merge entity @s {{start_interpolation:4,interpolation_duration:2,transformation:{{scale:[2f,{BEAM_STRETCH}f,2f]}}}}

scoreboard players set #mb_move_timer {ns}.data 0
data remove storage {ns}:zombies mystery_box.result

# The old spot is now inactive: rebuild the grayed crates at every inactive spot.
function {ns}:v{version}/zombies/mystery_box/refresh_disabled

# Unset when the spot has no name.
function {ns}:v{version}/zombies/mystery_box/read_location_name

execute unless data storage {ns}:zombies mystery_box.current_name run tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{{"text":"The Mystery Box has arrived at a new location!","color":"yellow"}}]
execute if data storage {ns}:zombies mystery_box.current_name run tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{{"text":"The Mystery Box has arrived at ","color":"yellow"}},{{"storage":"{ns}:zombies","nbt":"mystery_box.current_name","color":"gold","bold":true}},"!"]
""")

	## Run at the centre of a box that vanishes or lands: 0.7 second of lightning, as in Black Ops. Its planes are drawn like the column's.
	write_versioned_function("zombies/mystery_box/lightning", f"""
summon minecraft:item_display ~ ~ ~ {{Tags:["{ns}.mb_lightning","{ns}.zombies_entity"],item_display:"fixed",item:{{id:"minecraft:chest",count:1,components:{{"minecraft:item_model":"{ns}:mystery_box_lightning"}}}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1.9f,0f],scale:[1.67f,4000f,1.67f]}}}}
particle minecraft:end_rod ~ ~-0.5 ~ 1.2 0.6 1.2 0.02 25 force @a[distance=..64]
schedule function {ns}:v{version}/zombies/mystery_box/lightning_end 14t
""")
	write_versioned_function("zombies/mystery_box/lightning_end", f"""
kill @e[tag={ns}.mb_lightning]

# Once landed only: a box in the sky has no light.
execute if score #mb_move_timer {ns}.data matches 0 as {beam} run data merge entity @s {{start_interpolation:0,interpolation_duration:50,transformation:{{scale:[1f,{BEAM_STRETCH}f,1f]}}}}
""")

	## Two functions because the list index is dynamic. The macro only moves NBT, so no `text:` literal holds a macro argument
	## (that would mint a junk auto.lang_file key).
	write_versioned_function("zombies/mystery_box/read_location_name", f"""
# names[] is 0-based, box ids 1-based.
data remove storage {ns}:zombies mystery_box.current_name
execute as @n[tag={ns}.mystery_box_active] run scoreboard players operation #mb_name_idx {ns}.data = @s {ns}.mb.box
scoreboard players remove #mb_name_idx {ns}.data 1
execute store result storage {ns}:temp _mb_name_idx.idx int 1 run scoreboard players get #mb_name_idx {ns}.data
function {ns}:v{version}/zombies/mystery_box/read_location_name_at with storage {ns}:temp _mb_name_idx

# An empty name counts as no name.
execute if data storage {ns}:zombies mystery_box{{current_name:""}} run data remove storage {ns}:zombies mystery_box.current_name
""")

	write_versioned_function("zombies/mystery_box/read_location_name_at", f"""
$data modify storage {ns}:zombies mystery_box.current_name set from storage {ns}:zombies mystery_box.names[$(idx)]
""")

