
#> mgs:v5.10.0/multiplayer/editor/pick_secondary_camo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if score @s mgs.player.config matches 490 run data modify storage mgs:temp editor merge value {secondary_camo:"",secondary_camo_name:"Default"}
execute if score @s mgs.player.config matches 491 run data modify storage mgs:temp editor merge value {secondary_camo:"_autumn",secondary_camo_name:"Autumn"}
execute if score @s mgs.player.config matches 492 run data modify storage mgs:temp editor merge value {secondary_camo:"_galaxy",secondary_camo_name:"Galaxy"}
execute if score @s mgs.player.config matches 493 run data modify storage mgs:temp editor merge value {secondary_camo:"_gold",secondary_camo_name:"Gold"}
execute if score @s mgs.player.config matches 494 run data modify storage mgs:temp editor merge value {secondary_camo:"_red_polymer_stripes",secondary_camo_name:"Red Polymer"}
function mgs:v5.10.0/multiplayer/editor/set_secondary_full with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/editor/hub

