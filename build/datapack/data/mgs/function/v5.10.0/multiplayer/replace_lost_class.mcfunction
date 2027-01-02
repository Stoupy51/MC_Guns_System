
#> mgs:v5.10.0/multiplayer/replace_lost_class
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/apply_custom_class
#

execute if score @s mgs.mp.default = #loadout_id mgs.data run scoreboard players set @s mgs.mp.default 0
scoreboard players set @s mgs.mp.class 1
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.your_loadout_no_longer_exists_class_set_to_assault","fallback":"Your loadout no longer exists. Class set to Assault.","color":"yellow"}]
function mgs:v5.10.0/multiplayer/apply_class

