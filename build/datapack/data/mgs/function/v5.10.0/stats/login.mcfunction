
#> mgs:v5.10.0/stats/login
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/progression/tick_player
#

# Back during a later match than the one they left.
execute if entity @s[tag=mgs.give_class_menu,scores={mgs.mp.in_game=1}] unless score @s mgs.mp.match = #mp_match mgs.data run function mgs:v5.10.0/multiplayer/reset_player
execute if entity @s[tag=mgs.give_class_menu,scores={mgs.mp.in_game=1}] if data storage mgs:multiplayer game{state:"lobby"} run function mgs:v5.10.0/multiplayer/reset_player
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run attribute @s minecraft:movement_speed base reset
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run attribute @s minecraft:jump_strength base reset
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run effect clear @s darkness
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run effect clear @s blindness
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run effect clear @s night_vision

execute if entity @s[tag=mgs.give_class_menu,scores={mgs.mi.in_game=1}] if data storage mgs:missions game{state:"lobby"} run function mgs:v5.10.0/missions/reset_player
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run attribute @s minecraft:movement_speed base reset
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run attribute @s minecraft:jump_strength base reset
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run effect clear @s darkness
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run effect clear @s blindness
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run effect clear @s night_vision

scoreboard players set @s mgs.st.login 0
execute if score @s mgs.st.reset matches 1 run function mgs:v5.10.0/stats/finish_reset
execute unless score @s mgs.mp.xp_level matches 1.. run function mgs:v5.10.0/progression/mp/init
execute unless score @s mgs.zb.xp_level matches 1.. run function mgs:v5.10.0/progression/zb/init

function mgs:v5.10.0/players/read_name
data modify storage mgs:temp _st set value {}
data modify storage mgs:temp _st.uuid set from entity @s UUID
data modify storage mgs:temp _st.name set from storage mgs:temp _name
function mgs:v5.10.0/stats/login_as with storage mgs:temp _st

