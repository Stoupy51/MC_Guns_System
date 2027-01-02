
#> mgs:v5.10.0/multiplayer/editor/pick_equip2_camo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if score @s mgs.player.config matches 510 run data modify storage mgs:temp editor merge value {equip_slot2_camo:"",equip_slot2_camo_name:"Default"}
execute if score @s mgs.player.config matches 511 run data modify storage mgs:temp editor merge value {equip_slot2_camo:"_autumn",equip_slot2_camo_name:"Autumn"}
execute if score @s mgs.player.config matches 512 run data modify storage mgs:temp editor merge value {equip_slot2_camo:"_galaxy",equip_slot2_camo_name:"Galaxy"}
execute if score @s mgs.player.config matches 513 run data modify storage mgs:temp editor merge value {equip_slot2_camo:"_gold",equip_slot2_camo_name:"Gold"}
execute if score @s mgs.player.config matches 514 run data modify storage mgs:temp editor merge value {equip_slot2_camo:"_red_polymer_stripes",equip_slot2_camo_name:"Red Polymer"}

function mgs:v5.10.0/multiplayer/editor/hub

