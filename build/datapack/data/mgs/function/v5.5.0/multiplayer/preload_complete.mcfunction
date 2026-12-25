
#> mgs:v5.5.0/multiplayer/preload_complete
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/multiplayer/start 20t [ scheduled ]
#			mgs:v5.5.0/multiplayer/preload_complete 20t [ scheduled ]
#

execute unless score #in_multiplayer_map mgs.data matches 1 run return run function mgs:v5.5.0/shared/enter_map {mode:"multiplayer",fn:"mgs:v5.5.0/multiplayer/preload_complete"}

execute unless data storage mgs:multiplayer game{state:"preparing"} run return fail
function mgs:v5.5.0/shared/check_map_loaded {mode:"multiplayer"}
execute if score #map_loaded mgs.data matches 0 run return run schedule function mgs:v5.5.0/multiplayer/preload_complete 20t
function mgs:v5.5.0/shared/apply_time {mode:"multiplayer"}

execute as @a[scores={mgs.mp.in_game=1}] run gamemode adventure @s

function mgs:v5.5.0/shared/summon_oob {mode:"multiplayer"}

function mgs:v5.5.0/multiplayer/summon_spawns

function #mgs:multiplayer/on_game_start

scoreboard objectives add mgs.sidebar dummy
execute if data storage mgs:multiplayer game{gamemode:"ffa"} run function mgs:v5.5.0/multiplayer/gamemodes/ffa/setup
execute if data storage mgs:multiplayer game{gamemode:"tdm"} run function mgs:v5.5.0/multiplayer/gamemodes/tdm/setup
execute if data storage mgs:multiplayer game{gamemode:"dom"} run function mgs:v5.5.0/multiplayer/gamemodes/dom/setup
execute if data storage mgs:multiplayer game{gamemode:"hp"} run function mgs:v5.5.0/multiplayer/gamemodes/hp/setup
execute if data storage mgs:multiplayer game{gamemode:"snd"} run function mgs:v5.5.0/multiplayer/gamemodes/snd/setup
execute if data storage mgs:multiplayer game{gamemode:"demo"} run function mgs:v5.5.0/multiplayer/gamemodes/demo/setup
function mgs:v5.5.0/multiplayer/gamemodes/zones/turn

# After the entity and setup summons.
execute if data storage mgs:multiplayer game.map.start_commands[0] run function mgs:v5.5.0/shared/run_start_commands {mode:"multiplayer"}

# Score limit and initial timer values for the sidebar.
execute store result score #score_limit mgs.data run data get storage mgs:multiplayer game.score_limit
execute store result score #timer_sec mgs.data run scoreboard players get #mp_timer mgs.data
scoreboard players operation #timer_sec mgs.data /= #20 mgs.data
execute store result score #timer_min mgs.data run scoreboard players get #timer_sec mgs.data
scoreboard players operation #timer_min mgs.data /= #60 mgs.data
scoreboard players operation #timer_mod mgs.data = #timer_sec mgs.data
scoreboard players operation #timer_mod mgs.data %= #60 mgs.data
scoreboard players operation #timer_tens mgs.data = #timer_mod mgs.data
scoreboard players operation #timer_tens mgs.data /= #10 mgs.data
scoreboard players operation #timer_ones mgs.data = #timer_mod mgs.data
scoreboard players operation #timer_ones mgs.data %= #10 mgs.data

execute if data storage mgs:multiplayer game{gamemode:"ffa"} run function mgs:v5.5.0/multiplayer/gamemodes/ffa/sidebar
execute if data storage mgs:multiplayer game{gamemode:"tdm"} run function mgs:v5.5.0/multiplayer/gamemodes/tdm/sidebar
execute if data storage mgs:multiplayer game{gamemode:"dom"} run function mgs:v5.5.0/multiplayer/gamemodes/dom/sidebar
execute if data storage mgs:multiplayer game{gamemode:"hp"} run function mgs:v5.5.0/multiplayer/gamemodes/hp/sidebar
execute if data storage mgs:multiplayer game{gamemode:"snd"} run function mgs:v5.5.0/multiplayer/gamemodes/snd/sidebar
execute if data storage mgs:multiplayer game{gamemode:"demo"} run function mgs:v5.5.0/multiplayer/gamemodes/demo/sidebar

# Kills in the tab list.
scoreboard objectives setdisplay list mgs.mp.kills

function mgs:v5.5.0/multiplayer/tp_all_to_spawns

effect give @a[scores={mgs.mp.in_game=1}] darkness 25 255 true
effect give @a[scores={mgs.mp.in_game=1}] blindness 25 255 true
effect give @a[scores={mgs.mp.in_game=1}] night_vision 25 255 true
execute as @a[scores={mgs.mp.in_game=1}] run attribute @s minecraft:movement_speed base set 0
execute as @a[scores={mgs.mp.in_game=1}] run attribute @s minecraft:jump_strength base set 0

execute as @a[scores={mgs.mp.in_game=1}] at @s run function mgs:v5.5.0/multiplayer/apply_class

# Everyone, so classes can change during prep.
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.5.0/multiplayer/select_class

# For change detection during prep.
execute as @a[scores={mgs.mp.in_game=1}] run scoreboard players operation @s mgs.mp.prev_class = @s mgs.mp.class

# Prep lasts 10 s.
schedule function mgs:v5.5.0/multiplayer/end_prep 200t
scoreboard players set #mp_prep mgs.data 10
function mgs:v5.5.0/multiplayer/countdown

tellraw @a[scores={mgs.mp.in_game=1..}] ["","⚔ ",[{"text":"","color":"gold","bold":true},{"translate":"mgs.preparing","fallback":"Preparing"},"! "],{"translate":"mgs.choose_your_class_game_starts_in_10_seconds","fallback":"Choose your class! Game starts in 10 seconds!","color":"yellow"}]

execute if score #public_lobby mgs.config matches 1 run tellraw @a[scores={mgs.mp.in_game=1}] ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_can_leave_at_any_time","fallback":"You can leave at any time: ","color":"gray"},{"text":"","color":"yellow","click_event":{"action":"run_command","command":"/trigger mgs.player.config set 1650"},"hover_event":{"action":"show_text","value":"Leave your queue and your game"},"extra":["[🏠 ",{"translate":"mgs.leave_the_match","fallback":"Leave the match"},"]"]}]

