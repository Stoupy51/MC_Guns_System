
#> mgs:v5.10.0/multiplayer/editor/pick_equip1_camo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if score @s mgs.player.config matches 500 run data modify storage mgs:temp editor merge value {equip_slot1_camo:"",equip_slot1_camo_name:"Default"}
execute if score @s mgs.player.config matches 501 run data modify storage mgs:temp editor merge value {equip_slot1_camo:"_autumn",equip_slot1_camo_name:"Autumn"}
execute if score @s mgs.player.config matches 502 run data modify storage mgs:temp editor merge value {equip_slot1_camo:"_galaxy",equip_slot1_camo_name:"Galaxy"}
execute if score @s mgs.player.config matches 503 run data modify storage mgs:temp editor merge value {equip_slot1_camo:"_gold",equip_slot1_camo_name:"Gold"}
execute if score @s mgs.player.config matches 504 run data modify storage mgs:temp editor merge value {equip_slot1_camo:"_red_polymer_stripes",equip_slot1_camo_name:"Red Polymer"}

function mgs:v5.10.0/multiplayer/editor/hub

