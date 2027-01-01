
#> mgs:v5.9.1/multiplayer/custom/open
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.9.1/multiplayer/custom/target {base:80000}
execute unless score #access mgs.data matches 1.. run return fail
function mgs:v5.9.1/multiplayer/custom/card

