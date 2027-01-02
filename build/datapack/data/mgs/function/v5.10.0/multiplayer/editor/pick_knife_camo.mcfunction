
#> mgs:v5.10.0/multiplayer/editor/pick_knife_camo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if score @s mgs.player.config matches 600 run data modify storage mgs:temp editor merge value {knife_camo:"",knife_camo_name:"Default"}
execute if score @s mgs.player.config matches 601 run data modify storage mgs:temp editor merge value {knife_camo:"_autumn",knife_camo_name:"Autumn"}
execute if score @s mgs.player.config matches 602 run data modify storage mgs:temp editor merge value {knife_camo:"_galaxy",knife_camo_name:"Galaxy"}
execute if score @s mgs.player.config matches 603 run data modify storage mgs:temp editor merge value {knife_camo:"_gold",knife_camo_name:"Gold"}
execute if score @s mgs.player.config matches 604 run data modify storage mgs:temp editor merge value {knife_camo:"_red_polymer_stripes",knife_camo_name:"Red Polymer"}

function mgs:v5.10.0/multiplayer/editor/hub

