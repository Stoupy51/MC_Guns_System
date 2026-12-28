""" The downed tick: crawling, the single mannequin pass and solo Quick Revive. """
# Imports
from stewbeet import McFunction, Mem, write_versioned_function

from ....helpers import MGS_TAG
from ....helpers.enchantments import write_enchantment
from ....helpers.gauges import Gauge
from .shared import (
	BLEED_OUT_TICKS,
	BODY_REBUILD_TICKS,
	CAMERA_IN_EYES,
	CRAWL_SPEED,
	FALL_HEIGHT,
	FALL_TICKS,
	SOLO_QR_MAX,
	SOLO_QR_TICKS,
	revive_body_detect,
	revive_body_progress,
)


# Functions
def write_downed_tick() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("zombies/revive/tick", f"""
execute as @a[tag={ns}.downed_spectator,scores={{{ns}.zb.in_game=1}}] at @s run function {ns}:v{version}/zombies/revive/downed_tick

# Every second, bodies whose owner is gone.
scoreboard players operation #rv_sweep_mod {ns}.data = #total_tick {ns}.data
scoreboard players operation #rv_sweep_mod {ns}.data %= #20 {ns}.data
execute if score #rv_sweep_mod {ns}.data matches 0 as @e[type=minecraft:mannequin,tag={ns}.downed_mannequin] run function {ns}:v{version}/zombies/revive/orphan_check
""")

	## Run as a body. Only the owner's own ticks revive or bleed it, so with the owner offline (or out of the game) it would stay forever and look revivable.
	## The owner is whoever holds its id as zb.downed_id, downed or playing on as a doppelganger.
	write_versioned_function("zombies/revive/orphan_check", f"""
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
scoreboard players set #rv_owner_here {ns}.data 0
execute as @a[scores={{{ns}.zb.in_game=1}}] if score @s {ns}.zb.downed_id = #my_downed_id {ns}.data run scoreboard players set #rv_owner_here {ns}.data 1
execute if score #rv_owner_here {ns}.data matches 1 run return 0

execute as @e[tag={ns}.downed_hud,predicate={ns}:v{version}/zombies/revive/downed_id_match] run kill @s
execute as @e[tag={ns}.downed_cam,predicate={ns}:v{version}/zombies/revive/downed_id_match] run kill @s
kill @s
""")

	## Run as the downed player whose body is gone. Early on it is a spawn failure, not the player's fault; bleed keeps counting so the rebuilds are bounded.
	write_versioned_function("zombies/revive/body_missing", f"""
execute unless score @s {ns}.zb.bleed matches {BLEED_OUT_TICKS - BODY_REBUILD_TICKS}.. run return run function {ns}:v{version}/zombies/revive/body_lost
scoreboard players operation @s {ns}.zb.bleed -= #tick_delta {ns}.data

scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
execute as @e[type=minecraft:text_display,tag={ns}.downed_hud,predicate={ns}:v{version}/zombies/revive/downed_id_match] run kill @s

ride @s dismount
execute as @e[tag={ns}.downed_cam,predicate={ns}:v{version}/zombies/revive/downed_id_match] run kill @s
function {ns}:v{version}/zombies/revive/respawn_near_player
execute at @s run function {ns}:v{version}/zombies/revive/spawn_downed_body
""")

	## Run as the downed spectating player.
	write_versioned_function("zombies/revive/downed_tick", f"""
# Tag this player's mannequin once; everything below reuses that tag.
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
tag @e[tag={ns}.downed_mannequin,predicate={ns}:v{version}/zombies/revive/downed_id_match] add {ns}.downed_mine_temp

# A body out of the map bounds dies like a zombie would, and one gone (bounds or the void) ends the down.
execute if score #zb_has_bounds {ns}.data matches 1 as @n[tag={ns}.downed_mine_temp] at @s run function {ns}:v{version}/shared/check_bounds
execute unless entity @n[tag={ns}.downed_mine_temp] run return run function {ns}:v{version}/zombies/revive/body_missing

# Crawl inputs and yaw (x100) are read here, while @s is the player, because move_mannequin cannot
# find its owner reliably when several mannequins are close.
execute store result score #rv_yaw {ns}.data run data get entity @s Rotation[0] 100
scoreboard players set #crawl_vx {ns}.data 0
scoreboard players set #crawl_vz {ns}.data 0
execute if entity @s[predicate={ns}:v{version}/input/forward] run scoreboard players set #crawl_vz {ns}.data {int(CRAWL_SPEED * 1000)}
execute if entity @s[predicate={ns}:v{version}/input/backward] run scoreboard players set #crawl_vz {ns}.data -{int(CRAWL_SPEED * 1000)}
execute if entity @s[predicate={ns}:v{version}/input/left] run scoreboard players set #crawl_vx {ns}.data {int(CRAWL_SPEED * 1000)}
execute if entity @s[predicate={ns}:v{version}/input/right] run scoreboard players set #crawl_vx {ns}.data -{int(CRAWL_SPEED * 1000)}

# Camera on the mannequin's rotation from before this tick's yaw sync, then the player re-mounts it.
scoreboard players set #crawl_vy {ns}.data -400
execute at @n[tag={ns}.downed_mine_temp] as @e[tag={ns}.downed_cam,predicate={ns}:v{version}/zombies/revive/downed_id_match] run function {ns}:v{version}/zombies/revive/move_camera
ride @s mount @n[tag={ns}.downed_cam,predicate={ns}:v{version}/zombies/revive/downed_id_match]

execute as @n[tag={ns}.downed_mine_temp] at @s run function {ns}:v{version}/zombies/revive/move_mannequin

tag @e[tag={ns}.downed_mine_temp] remove {ns}.downed_mine_temp

# Game over: nobody is left to revive them, only the view of the body stays.
execute if data storage {ns}:zombies game{{state:"ended"}} run return 0

{revive_body_detect()}

# Solo Quick Revive: gated on the zb_qr_armed snapshot, since lose_all already removed the perk (see on_down).
execute if score #zb_reviving {ns}.data matches 0 if entity @s[tag={ns}.zb_qr_armed] run function {ns}:v{version}/zombies/revive/check_solo_qr

# The solo Quick Revive has its own action bar.
execute if score #zb_reviving {ns}.data matches ..1 run function {ns}:v{version}/zombies/revive/show_bleeding

{revive_body_progress(f"{ns}:v{version}/zombies/revive/revive_complete")}

execute if score @s {ns}.zb.bleed matches ..0 run function {ns}:v{version}/zombies/revive/bleed_out
""")

	## Run as the camera, at the body: 2 up and 3 behind it, once there from the eyes of the player. {ns}.data counts the ticks of the fall.
	write_versioned_function("zombies/revive/move_camera", f"""
execute if score @s {ns}.data matches {FALL_TICKS}.. run return run tp @s ^ ^2 ^-3

scoreboard players add @s {ns}.data 1
{fall_lines(ns)}
scoreboard players set #crawl_vy {ns}.data -{1000 * FALL_HEIGHT / FALL_TICKS:.0f}

# Hidden until then, or the camera would pass right in front of it.
execute if score @s {ns}.data matches {FALL_TICKS} run data modify entity @n[tag={ns}.downed_hud,predicate={ns}:v{version}/zombies/revive/downed_id_match] text_opacity set value -1b
""")

	## A rider who sneaks, as to aim, is put off by the game when the camera ticks: their view would tremble until the next tick of this pack.
	## So the body, which ticks right after the camera, puts them back on.
	write_enchantment("hold_view", {"minecraft:tick": [
		{"effect": {"type": "minecraft:run_function", "function": f"{ns}:v{version}/zombies/revive/hold_view"}},
	]})
	write_versioned_function("zombies/revive/give_hold_view", f"""
item replace entity @n[tag={ns}.downed_new] weapon.mainhand with minecraft:stone[item_model="minecraft:air",enchantments={{"{ns}:hold_view":1}}]
""")
	write_versioned_function("zombies/revive/hold_view", f"""
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
execute as @a[tag={ns}.downed_spectator,predicate={ns}:v{version}/zombies/revive/downed_id_match] run ride @s mount @n[tag={ns}.downed_cam,predicate={ns}:v{version}/zombies/revive/downed_id_match]
""")

	write_versioned_function("zombies/revive/show_bleeding", f"""
scoreboard players operation #rv_bleed {ns}.data = @s {ns}.zb.bleed
{Gauge.fill("#rv_bleed", f"#{BLEED_OUT_TICKS}")}
scoreboard players operation #rv_bleed {ns}.data /= #20 {ns}.data
data modify storage smithed.actionbar:input message set value {{json:["☠  ",{{"text":"Bleeding out  ","color":"red"}},{Gauge.component("red")},"  ",{{"score":{{"name":"#rv_bleed","objective":"{ns}.data"}}}},{{"text":"s","color":"gray"}}],priority:"override",freeze:2}}
function #smithed.actionbar:message
""")

	## Run as the downed player's mannequin, at it; #crawl_vx, #crawl_vy and #crawl_vz come from downed_tick.
	## Order: yaw sync, velocity, local to world, motion, HUD anchor.
	write_versioned_function("zombies/revive/move_mannequin", f"""
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get #rv_yaw {ns}.data
data modify entity @s Rotation[1] set value 0.0f

# Bookshelf physics: XZ from the crawl inputs, and a downward Y of its own because set_motion overrides gravity.
scoreboard players operation @s bs.vel.x = #crawl_vx {ns}.data
scoreboard players operation @s bs.vel.y = #crawl_vy {ns}.data
scoreboard players operation @s bs.vel.z = #crawl_vz {ns}.data
function #bs.move:local_to_canonical
function #bs.move:set_motion {{scale:0.001}}

tp @n[tag={ns}.downed_hud,predicate={ns}:v{version}/zombies/revive/downed_id_match] ~ ~2 ~
""")

	write_versioned_function("zombies/revive/check_solo_qr", f"""
# Only when @s is the only in-game player: in co-op a downed Quick Revive owner never self-revives.
execute store result score #zb_ingame_total {ns}.data if entity @a[scores={{{ns}.zb.in_game=1}}]
execute if score #zb_ingame_total {ns}.data matches 2.. run return 0
function {ns}:v{version}/zombies/revive/solo_qr_tick
""")

	## Fills over {SOLO_QR_TICKS} ticks.
	write_versioned_function("zombies/revive/solo_qr_tick", f"""
execute if score @s {ns}.zb.qr_uses matches {SOLO_QR_MAX}.. run return 0

# #zb_reviving 2 skips the decay logic.
scoreboard players set #zb_reviving {ns}.data 2

execute if score @s {ns}.zb.revive_p matches 0 run title @s subtitle {{"text":"You are down! Quick Revive gets you back up.","color":"gray"}}
scoreboard players operation @s {ns}.zb.revive_p += #tick_delta {ns}.data

scoreboard players operation #rv_solo {ns}.data = @s {ns}.zb.revive_p
{Gauge.fill("#rv_solo", f"#{SOLO_QR_TICKS}")}
data modify storage smithed.actionbar:input message set value {{json:["⚡  ",{{"text":"Quick Revive  ","color":"aqua"}},{Gauge.component("aqua")}],priority:"override",freeze:2}}
function #smithed.actionbar:message

execute if score @s {ns}.zb.revive_p matches {SOLO_QR_TICKS}.. run function {ns}:v{version}/zombies/revive/solo_qr_complete
""")

	write_versioned_function("zombies/revive/solo_qr_complete", f"""
tag @s remove {ns}.zb_qr_armed
function {ns}:v{version}/zombies/revive/spend_solo_qr
function {ns}:v{version}/zombies/revive/revive_complete
""")

	## The perk must be rebought after each use, and zb.qr_uses caps them (see perks/on_right_click).
	write_versioned_function("zombies/revive/spend_solo_qr", f"""
scoreboard players add @s {ns}.zb.qr_uses 1
tag @s remove {ns}.perk.quick_revive
scoreboard players set @s {ns}.zb.perk.quick_revive 0
execute if score @s {ns}.zb.qr_uses matches {SOLO_QR_MAX}.. run return run tellraw @s [{MGS_TAG},{{"text":"Quick Revive exhausted! ({SOLO_QR_MAX}/{SOLO_QR_MAX}) No more self-revives this game.","color":"dark_red"}}]
tellraw @s [{MGS_TAG},{{"text":"Quick Revive used! (","color":"gray"}},{{"score":{{"name":"@s","objective":"{ns}.zb.qr_uses"}},"color":"gray"}},{{"text":"/{SOLO_QR_MAX}) Rebuy for another self-revive.","color":"gray"}}]
""")


def fall_lines(ns: str) -> McFunction:
	""" The place of the camera at each tick of the fall, one line each, seen from a body that comes down meanwhile. """
	content: McFunction = ""
	for tick in range(1, FALL_TICKS + 1):
		done: float = tick / FALL_TICKS
		eased: float = done * done * (3 - 2 * done)
		body: float = FALL_HEIGHT * (1 - (tick - 1) / FALL_TICKS)
		up: float = CAMERA_IN_EYES + (2 - CAMERA_IN_EYES) * eased - body
		content += f"""
execute if score @s {ns}.data matches {tick} run tp @s ^ ^{up:.3f} ^{-3 * eased:.3f}
"""
	return content

