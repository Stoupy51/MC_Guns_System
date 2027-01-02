
#> mgs:v5.10.0/multiplayer/custom/toggle_visibility
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.10.0/multiplayer/custom/target {base:50000}
execute unless score #access mgs.data matches 2 run return fail
execute store success score #pub mgs.data unless data storage mgs:temp _loadout{public:1b}
function mgs:v5.10.0/multiplayer/custom/set_public with storage mgs:temp _target
function mgs:v5.10.0/multiplayer/custom/card

