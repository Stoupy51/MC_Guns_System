
#> mgs:v5.4.5/multiplayer/custom/toggle_favorite
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.4.5/multiplayer/custom/target {base:20000}
execute unless score #access mgs.data matches 1.. run return fail
data modify storage mgs:temp _target merge value {list:"favorites",counter:"favorites_count"}
function mgs:v5.4.5/multiplayer/custom/react with storage mgs:temp _target
function mgs:v5.4.5/multiplayer/custom/card

