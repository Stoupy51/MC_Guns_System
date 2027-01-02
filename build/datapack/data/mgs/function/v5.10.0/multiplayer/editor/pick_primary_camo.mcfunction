
#> mgs:v5.10.0/multiplayer/editor/pick_primary_camo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if score @s mgs.player.config matches 480 run data modify storage mgs:temp editor merge value {primary_camo:"",primary_camo_name:"Default"}
execute if score @s mgs.player.config matches 481 run data modify storage mgs:temp editor merge value {primary_camo:"_autumn",primary_camo_name:"Autumn"}
execute if score @s mgs.player.config matches 482 run data modify storage mgs:temp editor merge value {primary_camo:"_galaxy",primary_camo_name:"Galaxy"}
execute if score @s mgs.player.config matches 483 run data modify storage mgs:temp editor merge value {primary_camo:"_gold",primary_camo_name:"Gold"}
execute if score @s mgs.player.config matches 484 run data modify storage mgs:temp editor merge value {primary_camo:"_red_polymer_stripes",primary_camo_name:"Red Polymer"}
function mgs:v5.10.0/multiplayer/editor/set_primary_full with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/editor/hub

