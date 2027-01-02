
#> mgs:v5.10.0/lobby/second
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/tick
#

scoreboard players set #lv_tick mgs.data 0
scoreboard players add #now mgs.lobby.seen 1
scoreboard players operation @a mgs.lobby.seen = #now mgs.lobby.seen

# An editor who joins, leaves or disconnects changes which maps a vote offers, as a change to the maps does.
execute store result score #lv_n mgs.data if entity @a[tag=mgs.map_editor]
execute unless score #lv_n mgs.data = #lv_editors mgs.data run scoreboard players add #maps_revision mgs.data 1
scoreboard players operation #lv_editors mgs.data = #lv_n mgs.data

function mgs:v5.10.0/lobby/multiplayer/second
function mgs:v5.10.0/lobby/zombies/second
function mgs:v5.10.0/lobby/missions/second

