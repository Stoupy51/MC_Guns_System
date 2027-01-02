
#> mgs:v5.10.0/zombies/mystery_box/pool/edit_map
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/zombies/show_setup
#

execute unless data storage mgs:zombies game.map_id run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.select_a_zombies_map_first","fallback":"Select a zombies map first.","color":"red"}]
data remove storage mgs:temp _mb_map
function mgs:v5.10.0/zombies/mystery_box/pool/map_current with storage mgs:zombies game
function mgs:v5.10.0/zombies/mystery_box/read_pool
function mgs:v5.10.0/zombies/mystery_box/pool/dialog_map

