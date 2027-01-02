
#> mgs:v5.10.0/multiplayer/gamemodes/hp/tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/game_tick
#

scoreboard players operation #hp_rotate_timer mgs.data -= #tick_delta mgs.data
execute if score #hp_rotate_timer mgs.data matches ..0 run function mgs:v5.10.0/multiplayer/gamemodes/hp/rotate

scoreboard players operation #hp_rotate_sec mgs.data = #hp_rotate_timer mgs.data
scoreboard players operation #hp_rotate_sec mgs.data /= #20 mgs.data

# The hill, from 1 block under its marker to 3 above.
tag @a remove mgs.in_hp_zone
execute at @e[type=minecraft:marker,tag=mgs.hp_marker] positioned ~-2.5 ~-1 ~-2.5 run tag @a[dx=4,dy=3,dz=4,gamemode=!spectator,scores={mgs.mp.in_game=1}] add mgs.in_hp_zone

# 0 nobody, 1 red, 2 blue, 3 both.
scoreboard players set #zone_holder mgs.data 0
execute if entity @a[tag=mgs.in_hp_zone,scores={mgs.mp.team=1}] run scoreboard players add #zone_holder mgs.data 1
execute if entity @a[tag=mgs.in_hp_zone,scores={mgs.mp.team=2}] run scoreboard players add #zone_holder mgs.data 2
execute as @e[type=minecraft:marker,tag=mgs.hp_marker] at @s run function mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder

scoreboard players operation #hp_score_timer mgs.data -= #tick_delta mgs.data
execute if score #hp_score_timer mgs.data matches ..0 if score #zone_holder mgs.data matches 1..2 run function mgs:v5.10.0/multiplayer/gamemodes/hp/score_tick
execute if score #hp_score_timer mgs.data matches ..0 run scoreboard players set #hp_score_timer mgs.data 20

