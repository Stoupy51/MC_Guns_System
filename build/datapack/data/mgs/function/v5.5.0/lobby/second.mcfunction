
#> mgs:v5.5.0/lobby/second
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/lobby/tick
#

scoreboard players set #lv_tick mgs.data 0
scoreboard players add #now mgs.lobby.seen 1
scoreboard players operation @a mgs.lobby.seen = #now mgs.lobby.seen

function mgs:v5.5.0/lobby/multiplayer/second
function mgs:v5.5.0/lobby/zombies/second
function mgs:v5.5.0/lobby/missions/second

