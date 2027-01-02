
#> mgs:v5.10.0/progression/mp/award_hp_hold
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/hp/score_tick [ as @a[tag=mgs.in_hp_zone] ]
#

# Standing in the active hill, once per 5s
scoreboard players add @s mgs.mp.xp_total 1
scoreboard players add @s mgs.mp.xp_prog 1
scoreboard players add @s mgs.mp.xp_session 1
function mgs:v5.10.0/progression/mp/settle

