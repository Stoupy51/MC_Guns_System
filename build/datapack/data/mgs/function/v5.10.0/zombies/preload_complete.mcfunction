
#> mgs:v5.10.0/zombies/preload_complete
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/start 20t [ scheduled ]
#			mgs:v5.10.0/zombies/preload_complete 20t [ scheduled ]
#

execute unless score #in_zombies_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"zombies",fn:"mgs:v5.10.0/zombies/preload_complete"}

execute unless data storage mgs:zombies game{state:"preparing"} run return fail
function mgs:v5.10.0/shared/check_map_loaded {mode:"zombies"}
execute if score #map_loaded mgs.data matches 0 run return run schedule function mgs:v5.10.0/zombies/preload_complete 20t
function mgs:v5.10.0/shared/apply_time {mode:"zombies"}

execute as @a[scores={mgs.zb.in_game=1}] run gamemode adventure @s

execute if data storage mgs:zombies game.map.out_of_bounds run function mgs:v5.10.0/shared/summon_oob {mode:"zombies"}

function mgs:v5.10.0/zombies/summon_spawns

function #mgs:zombies/on_game_start

# After the entity and setup summons.
execute if data storage mgs:zombies game.map.start_commands[0] run function mgs:v5.10.0/shared/run_start_commands {mode:"zombies"}

function mgs:v5.10.0/zombies/tp_all_to_spawns

effect give @a[scores={mgs.zb.in_game=1}] darkness 25 255 true
effect give @a[scores={mgs.zb.in_game=1}] blindness 25 255 true
effect give @a[scores={mgs.zb.in_game=1}] night_vision 25 255 true
execute as @a[scores={mgs.zb.in_game=1}] run attribute @s minecraft:movement_speed base set 0
execute as @a[scores={mgs.zb.in_game=1}] run attribute @s minecraft:jump_strength base set 0

execute as @a[scores={mgs.zb.in_game=1}] run attribute @s minecraft:max_health base reset
execute as @a[scores={mgs.zb.in_game=1}] run attribute @s minecraft:entity_interaction_range base set 5

execute as @a[scores={mgs.zb.in_game=1}] at @s run function mgs:v5.10.0/zombies/inventory/give_starting_loadout

# Zonweeb only.
execute if data storage mgs:zombies game{variant:"zonweeb"} as @a[scores={mgs.zb.in_game=1}] run function mgs:v5.10.0/zombies/passive_ability_menu

# Prep lasts 10 s.
schedule function mgs:v5.10.0/zombies/end_prep 200t
scoreboard players set #zb_prep mgs.data 10
function mgs:v5.10.0/zombies/countdown

function mgs:v5.10.0/zombies/create_sidebar

# A loaded save announces its own round, and holds the picks of its players.
execute unless data storage mgs:zombies_saves loading run tellraw @a[scores={mgs.zb.in_game=1..}] ["","🧟 ",{"translate":"mgs.preparing_round_1_starts_in_10_seconds","fallback":"Preparing! Round 1 starts in 10 seconds!","color":"yellow"}]
execute unless data storage mgs:zombies_saves loading if data storage mgs:zombies game{variant:"zonweeb"} run tellraw @a[scores={mgs.zb.in_game=1..}] [{"text":"","hover_event":{"action":"show_text","value":"Open the menu"},"click_event":{"action":"run_command","command":"/trigger mgs.player.config set 5"}},"🧬 ",{"translate":"mgs.pick_your_passive_and_your_ability","fallback":"Pick your passive and your ability","color":"green","underlined":true}]

function mgs:v5.10.0/zombies/escort/setup_lure_center

execute if data storage mgs:zombies game.map.mystery_box.positions[0] run function mgs:v5.10.0/zombies/mystery_box/setup_positions

execute if data storage mgs:zombies game.map.pap_machines[0] run function mgs:v5.10.0/zombies/pap/setup

execute if data storage mgs:zombies game.map.barricades[0] run function mgs:v5.10.0/zombies/barricades/setup

execute if data storage mgs:zombies game.map.power_switch[0] run function mgs:v5.10.0/zombies/power/setup

execute if data storage mgs:zombies game.map.doors[0] run function mgs:v5.10.0/zombies/doors/setup

execute if data storage mgs:zombies game.map.wallbuys[0] run function mgs:v5.10.0/zombies/wallbuys/setup

execute if data storage mgs:zombies game.map.perks[0] run function mgs:v5.10.0/zombies/perks/setup

execute if data storage mgs:zombies game.map.perks[0] run function mgs:v5.10.0/zombies/perks/update_quick_revive

execute if data storage mgs:zombies game.map.wunderfizz[0] run function mgs:v5.10.0/zombies/wunderfizz/setup

execute if data storage mgs:zombies game.map.traps[0] run function mgs:v5.10.0/zombies/traps/setup

execute if data storage mgs:zombies_saves loading run function mgs:v5.10.0/zombies/save/restore

execute if score #public_lobby mgs.config matches 1 run tellraw @a[scores={mgs.zb.in_game=1}] ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_can_leave_at_any_time","fallback":"You can leave at any time: ","color":"gray"},{"text":"","color":"yellow","click_event":{"action":"run_command","command":"/trigger mgs.player.config set 1650"},"hover_event":{"action":"show_text","value":"Leave your queue and your game"},"extra":["[🏠 ",{"translate":"mgs.leave_the_zombies_game","fallback":"Leave the Zombies game"},"]"]}]

