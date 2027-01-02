
#> mgs:v5.10.0/progression/mp/award_match_loss
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/xp/on_game_end [ as @a[scores={mgs.mp.in_game=1},tag=!mgs.xp_winner] ]
#

# Match loss or draw, to everyone who played it
scoreboard players add @s mgs.mp.xp_total 20
scoreboard players add @s mgs.mp.xp_prog 20
scoreboard players add @s mgs.mp.xp_session 20
function mgs:v5.10.0/progression/mp/settle

scoreboard players add @s mgs.st.mp.games 1
scoreboard players add @s mgs.st.mp.losses 1
function mgs:v5.10.0/stats/mp/gamemode_game with storage mgs:multiplayer game

