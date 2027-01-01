
#> mgs:v5.9.1/multiplayer/custom/like
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.9.1/multiplayer/custom/target {base:30000}
execute unless score #access mgs.data matches 1.. run return fail
data modify storage mgs:temp _target merge value {list:"liked",counter:"likes"}
function mgs:v5.9.1/multiplayer/custom/react with storage mgs:temp _target
function mgs:v5.9.1/multiplayer/custom/card

