
#> mgs:v5.8.1/multiplayer/custom/toggle_favorite
#
# @within	mgs:v5.8.1/dialog/close_then
#			mgs:v5.8.1/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.8.1/multiplayer/custom/target {base:20000}
execute unless score #access mgs.data matches 1.. run return fail
data modify storage mgs:temp _target merge value {list:"favorites",counter:"favorites_count"}
function mgs:v5.8.1/multiplayer/custom/react with storage mgs:temp _target
function mgs:v5.8.1/multiplayer/custom/card

