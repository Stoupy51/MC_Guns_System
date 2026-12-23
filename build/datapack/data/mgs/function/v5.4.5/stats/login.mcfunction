
#> mgs:v5.4.5/stats/login
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/progression/tick_player
#

execute if entity @s[tag=mgs.give_class_menu,scores={mgs.mp.in_game=1}] if data storage mgs:multiplayer game{state:"lobby"} run function mgs:v5.4.5/multiplayer/reset_player
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run attribute @s minecraft:movement_speed base reset
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run attribute @s minecraft:jump_strength base reset
execute if entity @s[tag=mgs.give_class_menu,scores={mgs.mi.in_game=1}] if data storage mgs:missions game{state:"lobby"} run function mgs:v5.4.5/missions/reset_player
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run attribute @s minecraft:movement_speed base reset
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run attribute @s minecraft:jump_strength base reset

scoreboard players set @s mgs.st.login 0
execute if score @s mgs.st.reset matches 1 run function mgs:v5.4.5/stats/finish_reset
execute unless score @s mgs.mp.xp_level matches 1.. run function mgs:v5.4.5/progression/mp/init
execute unless score @s mgs.zb.xp_level matches 1.. run function mgs:v5.4.5/progression/zb/init

function mgs:v5.4.5/players/read_name
data modify storage mgs:temp _st set value {}
data modify storage mgs:temp _st.uuid set from entity @s UUID
data modify storage mgs:temp _st.name set from storage mgs:temp _name
function mgs:v5.4.5/stats/login_as with storage mgs:temp _st

