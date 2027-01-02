
#> mgs:v5.10.0/multiplayer/custom/select
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.10.0/multiplayer/custom/target {base:10000}
execute unless score #access mgs.data matches 1.. run return fail
execute store result storage mgs:temp _loadout.class int 1 run scoreboard players operation #loadout_id mgs.data *= #minus_one mgs.data
function mgs:v5.10.0/multiplayer/choose_class with storage mgs:temp _loadout

