
#> mgs:v5.10.0/multiplayer/gamemodes/ffa/on_kill
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/on_kill_signal
#

scoreboard players add @s mgs.mp.kills 1

function mgs:v5.10.0/multiplayer/gamemodes/ffa/sidebar

execute store result score #score_limit mgs.data run data get storage mgs:multiplayer game.score_limit
execute if score @s mgs.mp.kills >= #score_limit mgs.data run function mgs:v5.10.0/multiplayer/gamemodes/ffa/player_wins

