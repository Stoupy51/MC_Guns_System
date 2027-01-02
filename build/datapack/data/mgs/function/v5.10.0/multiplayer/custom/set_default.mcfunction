
#> mgs:v5.10.0/multiplayer/custom/set_default
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.10.0/multiplayer/custom/target {base:60000}
execute unless score #access mgs.data matches 2 run return fail
execute if score @s mgs.mp.default = #loadout_id mgs.data run scoreboard players set #loadout_id mgs.data 0
scoreboard players operation @s mgs.mp.default = #loadout_id mgs.data
function mgs:v5.10.0/multiplayer/custom/card

