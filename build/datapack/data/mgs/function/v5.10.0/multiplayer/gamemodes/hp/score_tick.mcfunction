
#> mgs:v5.10.0/multiplayer/gamemodes/hp/score_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/hp/tick
#

execute at @e[type=minecraft:marker,tag=mgs.hp_marker] run playsound minecraft:block.note_block.bell player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 1.2
execute if score #zone_holder mgs.data matches 1 run scoreboard players add #red mgs.mp.team 1
execute if score #zone_holder mgs.data matches 2 run scoreboard players add #blue mgs.mp.team 1

execute if score #hp_xp_captured mgs.data matches 0 if score #zone_holder mgs.data matches 1 run function mgs:v5.10.0/multiplayer/gamemodes/hp/captured_red
execute if score #hp_xp_captured mgs.data matches 0 if score #zone_holder mgs.data matches 2 run function mgs:v5.10.0/multiplayer/gamemodes/hp/captured_blue

# Every 5 s; no message, the bar moving is the feedback.
scoreboard players remove #hp_xp_hold mgs.data 1
execute if score #hp_xp_hold mgs.data matches ..0 as @a[tag=mgs.in_hp_zone] run function mgs:v5.10.0/progression/mp/award_hp_hold
execute if score #hp_xp_hold mgs.data matches ..0 run scoreboard players set #hp_xp_hold mgs.data 5

function mgs:v5.10.0/multiplayer/check_team_win

