""" Each power-up's effect: timed buffs, Nuke, Carpenter, Random Perk and the sales. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....helpers import MGS_TAG
from ....helpers.text import Text
from .icons import icon
from .types import POWERUP_TYPES, TIMED_POWERUPS, PowerupType, pu_activate_sound, pu_snd


# Functions
def write_powerup_effects() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Insta Kill, Double Points and Unlimited Ammo share one bossbar and score pattern (TIMED_POWERUPS).
	for pu_id, v in TIMED_POWERUPS.items():
		write_versioned_function(f"zombies/powerups/activate/{pu_id}", f"""
{start_lines(pu_id)}
scoreboard players operation @a[scores={{{ns}.zb.in_game=1}}] {ns}.special.{v.scoreboard} = #pu_duration {ns}.data
{pu_activate_sound(ns, v)}
""")

	## Carpenter: repairs every barricade, +200 points (doubled with Double Points), no chat message.
	write_versioned_function("zombies/powerups/activate/carpenter", f"""
function {ns}:v{version}/zombies/barricades/repair_all
{pu_snd(ns, "carpenter")}
scoreboard players add @a[scores={{{ns}.zb.in_game=1}}] {ns}.zb.points 200
scoreboard players add @a[scores={{{ns}.zb.in_game=1,{ns}.special.double_points=1..}}] {ns}.zb.points 200
""")

	## Nuke: white screen flash, zombies catch fire, +400 points (+800 with Double Points), no chat message.
	write_versioned_function("zombies/powerups/activate/nuke", f"""
function {ns}:zombies/bonus/nuke
scoreboard players add @a[scores={{{ns}.zb.in_game=1}}] {ns}.zb.points 400
scoreboard players add @a[scores={{{ns}.zb.in_game=1,{ns}.special.double_points=1..}}] {ns}.zb.points 400

{pu_snd(ns, "nuke")}
{pu_snd(ns, "nuke_additional")}
{pu_snd(ns, "nuke_soul", 0.8)}

# About 1 s of white flash for every player.
execute as @a[scores={{{ns}.zb.in_game=1}}] run function {ns}:v{version}/zombies/powerups/nuke_flash
execute as @e[tag={ns}.nukable] at @s run function {ns}:v{version}/zombies/powerups/nuke_fire_one
""")

	## The firework `flash` particle at the camera renders a brief white fullscreen flash (BO nuke).
	write_versioned_function("zombies/powerups/nuke_flash", """
execute at @s anchored eyes run particle minecraft:flash{color:[1.0,1.0,1.0,1.0]} ^ ^ ^0.4 0 0 0 0 1 force @s
""")

	## Run as a nukable entity.
	write_versioned_function("zombies/powerups/nuke_fire_one", f"""
data merge entity @s {{Fire:1200s}}
effect give @s minecraft:fire_resistance infinite 0 true
particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.02 12 force @a[scores={{{ns}.zb.in_game=1}},distance=..48]
particle minecraft:soul_fire_flame ~ ~1 ~ 0.3 0.5 0.3 0.02 6 force @a[scores={{{ns}.zb.in_game=1}},distance=..48]
""")

	## Random Perk: one the collector does not own, out of those the machines of this map can give, Der Wunderfizz included (see perks pool/*).
	write_versioned_function("zombies/powerups/activate/random_perk", f"""
tag @p[tag={ns}.pu_collecting] add {ns}.pool_target
execute store success score #pool_all_perks {ns}.data if data storage {ns}:zombies game.map.wunderfizz[{{all_perks:1b}}]
function {ns}:v{version}/zombies/perks/pool/choose
tag @a[tag={ns}.pool_target] remove {ns}.pool_target

execute if score #pool_chosen {ns}.data matches ..-1 run return run tellraw @p[tag={ns}.pu_collecting] [{MGS_TAG},{{"text":"You already own every available perk!","color":"yellow"}}]

execute as @p[tag={ns}.pu_collecting] run function {ns}:v{version}/zombies/perks/apply with storage {ns}:temp _pool

tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{icon("random_perk")},{{"text":" Random Perk dropped for ","color":"light_purple"}},{Text.player(ns, f"@p[tag={ns}.pu_collecting]", side="zb", color="light_purple", bold="true")},{{"text":"!","color":"light_purple"}}]
{pu_snd(ns, "random_perk")}
""")

	## Free PaP
	write_versioned_function("zombies/powerups/activate/free_pap", f"""
execute as @p[tag={ns}.pu_collecting] run function {ns}:v{version}/zombies/pap/on_free_pap
""")

	## Cash Drop: 400 to 1600 points to everyone, doubled with Double Points.
	write_versioned_function("zombies/powerups/activate/cash_drop", f"""
execute store result score #pu_cash {ns}.data run random value 4..16
scoreboard players operation #pu_cash {ns}.data *= #100 {ns}.data

# Doubled when the collector has Double Points.
execute if score @p[tag={ns}.pu_collecting] {ns}.special.double_points matches 1.. run scoreboard players operation #pu_cash {ns}.data *= #2 {ns}.data

execute as @a[scores={{{ns}.zb.in_game=1}}] run scoreboard players operation @s {ns}.zb.points += #pu_cash {ns}.data

tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{icon("cash_drop")},{{"text":" Cash Drop! ","color":"green","bold":true}},{{"text":"+","color":"gold"}},{{"score":{{"name":"#pu_cash","objective":"{ns}.data"}},"color":"gold","bold":true}},{{"text":" points each!","color":"gold"}}]
{pu_snd(ns, "bonus_points")}
""")

	## Fire Sale: the Mystery Box costs 10 points (global timer and bossbar).
	write_versioned_function("zombies/powerups/activate/fire_sale", f"""
# An already running Fire Sale does not restart its song or temporary boxes.
scoreboard players set #fs_was_active {ns}.data 0
execute if score #zb_fire_sale_timer {ns}.data matches 1.. run scoreboard players set #fs_was_active {ns}.data 1

# Saved only outside a Fire Sale, so the discount is never snapshotted.
execute if score #zb_fire_sale_timer {ns}.data matches ..0 run scoreboard players operation #zb_fire_sale_saved {ns}.data = #zb_mystery_box_price {ns}.config

scoreboard players set #zb_mystery_box_price {ns}.config 10
{start_lines("fire_sale")}
scoreboard players operation #zb_fire_sale_timer {ns}.data = #pu_duration {ns}.data

execute if score #fs_was_active {ns}.data matches 0 run {pu_snd(ns, "fire_sale")}
execute if score #fs_was_active {ns}.data matches 0 as @a[scores={{{ns}.zb.in_game=1..}}] run playsound {ns}:zombies/powerups/fire_sale_song ambient @s ~ ~ ~ 0.3 1.0
execute if score #fs_was_active {ns}.data matches 0 run function {ns}:v{version}/zombies/mystery_box/fire_sale_start
""")

	write_versioned_function("zombies/powerups/fire_sale_tick", f"""
scoreboard players operation #zb_fire_sale_timer {ns}.data -= #tick_delta {ns}.data

# Expired: restore the price, remove the bossbar, stop the song, remove the temporary boxes.
execute if score #zb_fire_sale_timer {ns}.data matches ..0 run scoreboard players operation #zb_mystery_box_price {ns}.config = #zb_fire_sale_saved {ns}.data
execute if score #zb_fire_sale_timer {ns}.data matches ..0 run bossbar remove {ns}:pu_fire_sale
execute if score #zb_fire_sale_timer {ns}.data matches ..0 run stopsound @a[scores={{{ns}.zb.in_game=1..}}] ambient {ns}:zombies/powerups/fire_sale_song
execute if score #zb_fire_sale_timer {ns}.data matches ..0 run function {ns}:v{version}/zombies/mystery_box/fire_sale_end

execute if score #zb_fire_sale_timer {ns}.data matches 1.. store result bossbar {ns}:pu_fire_sale value run scoreboard players get #zb_fire_sale_timer {ns}.data
""")

	## Bonfire Sale: Pack-a-Punch costs 1000.
	write_versioned_function("zombies/powerups/activate/bonfire_sale", f"""
{start_lines("bonfire_sale")}
scoreboard players operation #zb_bonfire_sale_timer {ns}.data = #pu_duration {ns}.data
{pu_snd(ns, "bonfire_sale")}
""")

	write_versioned_function("zombies/powerups/bonfire_sale_tick", f"""
scoreboard players operation #zb_bonfire_sale_timer {ns}.data -= #tick_delta {ns}.data
execute if score #zb_bonfire_sale_timer {ns}.data matches ..0 run bossbar remove {ns}:pu_bonfire_sale
execute if score #zb_bonfire_sale_timer {ns}.data matches 1.. store result bossbar {ns}:pu_bonfire_sale value run scoreboard players get #zb_bonfire_sale_timer {ns}.data
""")


def start_lines(pu_id: str) -> str:
	""" Commands putting its duration in #pu_duration and its boss bar up. One player with the x1.5 passive makes it last longer for the whole team. """
	ns: str = Mem.ctx.project_id
	data: PowerupType = POWERUP_TYPES[pu_id]
	bar: str = f"{ns}:{data.bossbar_id}"
	players: str = f"@a[scores={{{ns}.zb.in_game=1..}}]"
	return f"""
scoreboard players set #pu_duration {ns}.data {data.duration}
execute if entity @a[scores={{{ns}.zb.in_game=1,{ns}.zb.passive=2}}] run scoreboard players set #pu_duration {ns}.data {data.duration * 3 // 2}

bossbar remove {bar}
bossbar add {bar} ["",{icon(pu_id)},"  ",{{"text":"{data.display}","bold":true,"color":"{data.color}"}}]
execute store result bossbar {bar} max run scoreboard players get #pu_duration {ns}.data
execute store result bossbar {bar} value run scoreboard players get #pu_duration {ns}.data
bossbar set {bar} color {data.bb_color}
bossbar set {bar} style progress
bossbar set {bar} players {players}
""".strip()

