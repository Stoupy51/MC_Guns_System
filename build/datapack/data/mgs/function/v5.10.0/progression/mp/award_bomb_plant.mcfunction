
#> mgs:v5.10.0/progression/mp/award_bomb_plant
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/bomb_planted
#			mgs:v5.10.0/multiplayer/gamemodes/demo/site_planted [ as @a[tag=mgs.xp_earner] ]
#

# S&D or Demolition plant, to whoever was channeling it
scoreboard players add @s mgs.mp.xp_total 20
scoreboard players add @s mgs.mp.xp_prog 20
scoreboard players add @s mgs.mp.xp_session 20

# Observers of this award
scoreboard players add @s mgs.adv.mp.objectives 1
function mgs:v5.10.0/progression/adv/mp/objectives/check
function mgs:v5.10.0/progression/mp/settle

scoreboard players add @s mgs.st.mp.plants 1

