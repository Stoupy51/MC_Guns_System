""" Going down: the body left on the spot, its name HUD and the camera that leaves the player's eyes for a view of it. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....helpers import MGS_TAG
from ....helpers.probes import Probe
from ....helpers.text import Text
from ....helpers.titles import TitleTimes
from .shared import BLEED_OUT_TICKS, CAMERA_IN_EYES, CAMERA_OVER_HEAD, FALL_HEIGHT


# Functions
def write_going_down() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Run as a living player, at them: from zombies/hurt_player in place of their last hit, or from zombies/on_respawn once back on the spot vanilla killed them on.
	write_versioned_function("zombies/revive/on_down", f"""
# A death takes the effects off and gives the health back.
effect clear @s
effect give @s minecraft:instant_health 1 10 true

# Dying Wish first: off cooldown, it replaces going down with a berserk. Must stay above Who's Who.
execute if score @s {ns}.zb.perk.dying_wish matches 1 if score @s {ns}.zb.dw_cd matches ..0 run return run function {ns}:v{version}/zombies/perks/dying_wish_trigger

scoreboard players add @s {ns}.zb.downs 1
scoreboard players add @s {ns}.st.zb.downs 1

# A doppelganger who rebought Who's Who leaves a new body, and forfeits the first one.
execute if entity @s[tag={ns}.ww_active] if score @s {ns}.zb.perk.whos_who matches 1 run function {ns}:v{version}/zombies/whos_who/forfeit

# Who's Who: play on as a doppelganger with a pistol while the body waits for a revive, solo or co-op.
# It sits above the solo Quick Revive and Tombstone paths, so it wins over both.
execute if score @s {ns}.zb.perk.whos_who matches 1 run return run function {ns}:v{version}/zombies/whos_who/on_down

# Electric Cherry: a full-strength discharge (used == cap == 1) before the perk is stripped (BO behaviour).
scoreboard players set #ec_used {ns}.data 1
scoreboard players set #ec_cap {ns}.data 1
execute if score @s {ns}.special.electric_cherry matches 1 run function {ns}:v{version}/zombies/perks/electric_cherry_shock

# The body of a doppelganger is still waiting for a revive.
execute if entity @s[tag={ns}.ww_active] run return run function {ns}:v{version}/zombies/whos_who/back_to_body

scoreboard players set @s {ns}.zb.bleed {BLEED_OUT_TICKS}
scoreboard players set @s {ns}.zb.revive_p 0
scoreboard players add #downed_id_next {ns}.data 1
scoreboard players operation @s {ns}.zb.downed_id = #downed_id_next {ns}.data
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
function {ns}:v{version}/zombies/revive/spawn_downed_body

# Hidden while move_camera goes from the player's eyes to behind the body.
data modify entity @n[tag={ns}.downed_hud,predicate={ns}:v{version}/zombies/revive/downed_id_match] text_opacity set value 5b
function {ns}:v{version}/zombies/revive/lie_down
""")

	## Run as a player at their body, whose id is in #my_downed_id: they lose their perks and watch it from its camera.
	write_versioned_function("zombies/revive/lie_down", f"""
scoreboard players set @s {ns}.zb.downed 1
tag @s add {ns}.downed_spectator

# For respawn_near_player: these scores stay as they are while the player is out of the round.
{Probe.block()}

# Tombstone: snapshot the perks before they are stripped. Never reached by a Who's Who down.
execute if score @s {ns}.zb.perk.tombstone matches 1 run function {ns}:v{version}/zombies/perks/tombstone_on_down

# Solo Quick Revive: snapshot ownership before lose_all strips the perk, since the auto-revive runs a tick later
# from downed_tick. Recomputed on every down.
tag @s remove {ns}.zb_qr_armed
execute if entity @s[tag={ns}.perk.quick_revive] run tag @s add {ns}.zb_qr_armed

function {ns}:v{version}/zombies/perks/lose_all

gamemode spectator @s
ride @s mount @n[tag={ns}.downed_cam,predicate={ns}:v{version}/zombies/revive/downed_id_match]

{TitleTimes.BAD_NEWS.cmd()}
title @s title ["☠"]
title @s subtitle [{{"text":"You are down! A teammate can revive you.","color":"gray"}}]
tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{Text.player(ns, "@s", side="zb", color="red")},{{"text":" is down!","color":"gray"}}]
""")

	## Run as a player, at them: leaves their revivable body (mannequin with armor and skin, name HUD, camera) there, for a normal down and Who's Who. Needs a fresh downed_id.
	write_versioned_function("zombies/revive/spawn_downed_body", f"""
# The camera, in the eyes of the player, has to tick before the body (see hold_view).
summon minecraft:item_display ~ ~{CAMERA_IN_EYES} ~ {{Tags:["{ns}.downed_cam","{ns}.downed_cam_new","{ns}.zombies_entity"],teleport_duration:1}}
execute if predicate {ns}:v{version}/input/sneak run tp @n[tag={ns}.downed_cam_new] ~ ~{CAMERA_OVER_HEAD} ~
scoreboard players operation @n[tag={ns}.downed_cam_new] {ns}.zb.downed_id = @s {ns}.zb.downed_id
tag @n[tag={ns}.downed_cam_new] remove {ns}.downed_cam_new

# Glowing, so the squad finds a body on the floor in a horde before it bleeds out.
summon minecraft:mannequin ~ ~{FALL_HEIGHT} ~ {{Invulnerable:1b,Glowing:1b,pose:"swimming",hide_description:true,Tags:["{ns}.downed_mannequin","{ns}.downed_new","{ns}.zombies_entity"]}}
data modify entity @n[tag={ns}.downed_new] Rotation set from entity @s Rotation

team join {ns}.downed @n[tag={ns}.downed_new]
scoreboard players operation @n[tag={ns}.downed_new] {ns}.zb.downed_id = @s {ns}.zb.downed_id

data modify entity @n[tag={ns}.downed_new] equipment set from entity @s equipment
data remove entity @n[tag={ns}.downed_new] equipment.offhand

# The get_username loot table gives a player_head with the profile, for the skin and the name.
loot replace entity @n[tag={ns}.downed_new] weapon.mainhand loot {ns}:get_username
data modify entity @n[tag={ns}.downed_new] profile set from entity @n[tag={ns}.downed_new] equipment.mainhand.components."minecraft:profile"
data modify storage {ns}:temp rv_name set from entity @n[tag={ns}.downed_new] equipment.mainhand.components."minecraft:profile".name
execute unless data storage {ns}:temp rv_name run data modify storage {ns}:temp rv_name set value "???"
item replace entity @n[tag={ns}.downed_new] weapon.mainhand with minecraft:air
function {ns}:v{version}/zombies/revive/give_hold_view

# see_through, so the name reads through walls and zombies.
summon minecraft:text_display ~ ~2 ~ {{Tags:["{ns}.downed_hud","{ns}.downed_hud_new","{ns}.zombies_entity"],billboard:"vertical",background:0,shadow:1b,see_through:1b,teleport_duration:1,transformation:{{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5f,1.5f,1.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}},text:[{{"text":"...","color":"yellow"}},{{"text":" ↓","color":"yellow"}}]}}
function {ns}:v{version}/zombies/revive/set_hud_name with storage {ns}:temp

scoreboard players operation @n[tag={ns}.downed_hud_new] {ns}.zb.downed_id = @s {ns}.zb.downed_id

tag @e[tag={ns}.downed_new] remove {ns}.downed_new
tag @e[tag={ns}.downed_hud_new] remove {ns}.downed_hud_new
""")

	## Player names only hold [A-Za-z0-9_].
	write_versioned_function("zombies/revive/set_hud_name", f"""
$data modify entity @n[tag={ns}.downed_hud_new] text set value [{{"text":"$(rv_name)","color":"yellow"}},{{"text":" ↓","color":"yellow"}}]
""")

	write_versioned_function("zombies/revive/tp_revive_pos", """
$tp @s $(rv_x) $(rv_y) $(rv_z)
""")

