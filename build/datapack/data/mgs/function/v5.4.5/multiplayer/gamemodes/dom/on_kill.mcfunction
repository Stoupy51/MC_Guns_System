
#> mgs:v5.4.5/multiplayer/gamemodes/dom/on_kill
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/multiplayer/on_kill_signal
#

scoreboard players add @s mgs.mp.kills 1
execute if score @s mgs.mp.team matches 1 run scoreboard players add #red mgs.mp.team 1
execute if score @s mgs.mp.team matches 2 run scoreboard players add #blue mgs.mp.team 1

function #bs.sidebar:refresh {objective:"mgs.sidebar"}

function mgs:v5.4.5/multiplayer/check_team_win

