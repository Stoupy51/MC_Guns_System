
#> mgs:v5.10.0/missions/preload_complete
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/start 20t [ scheduled ]
#			mgs:v5.10.0/missions/preload_complete 20t [ scheduled ]
#

execute unless score #in_missions_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"missions",fn:"mgs:v5.10.0/missions/preload_complete"}

execute unless data storage mgs:missions game{state:"preparing"} run return fail
function mgs:v5.10.0/shared/check_map_loaded {mode:"missions"}
execute if score #map_loaded mgs.data matches 0 run return run schedule function mgs:v5.10.0/missions/preload_complete 20t
function mgs:v5.10.0/shared/apply_time {mode:"missions"}

execute as @a[scores={mgs.mi.in_game=1}] run gamemode adventure @s

function mgs:v5.10.0/shared/summon_oob {mode:"missions"}

function mgs:v5.10.0/missions/summon_spawns

function #mgs:missions/on_mission_start

function mgs:v5.10.0/missions/tp_all_to_spawns

effect give @a[scores={mgs.mi.in_game=1}] darkness 25 255 true
effect give @a[scores={mgs.mi.in_game=1}] blindness 25 255 true
effect give @a[scores={mgs.mi.in_game=1}] night_vision 25 255 true
execute as @a[scores={mgs.mi.in_game=1}] run attribute @s minecraft:movement_speed base set 0
execute as @a[scores={mgs.mi.in_game=1}] run attribute @s minecraft:jump_strength base set 0

execute as @a[scores={mgs.mi.in_game=1}] run attribute @s minecraft:waypoint_receive_range base reset

execute as @a[scores={mgs.mi.in_game=1}] at @s run function mgs:v5.10.0/multiplayer/apply_class

execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.10.0/multiplayer/select_class

# For change detection during prep.
execute as @a[scores={mgs.mi.in_game=1}] run scoreboard players operation @s mgs.mp.prev_class = @s mgs.mp.class

# Prep lasts 9 s.
schedule function mgs:v5.10.0/missions/end_prep 180t
scoreboard players set #mi_prep mgs.data 9
function mgs:v5.10.0/missions/countdown

tellraw @a[scores={mgs.mi.in_game=1..}] ["",{"text":"","color":"aqua","bold":true},"🎯 ",{"translate":"mgs.preparing_choose_your_class_mission_starts_in_9_seconds","fallback":"Preparing! Choose your class! Mission starts in 9 seconds!","color":"yellow"}]

execute if score #public_lobby mgs.config matches 1 run tellraw @a[scores={mgs.mi.in_game=1}] ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_can_leave_at_any_time","fallback":"You can leave at any time: ","color":"gray"},{"text":"","color":"yellow","click_event":{"action":"run_command","command":"/trigger mgs.player.config set 1650"},"hover_event":{"action":"show_text","value":"Leave your queue and your game"},"extra":["[🏠 ",{"translate":"mgs.leave_the_mission","fallback":"Leave the mission"},"]"]}]

