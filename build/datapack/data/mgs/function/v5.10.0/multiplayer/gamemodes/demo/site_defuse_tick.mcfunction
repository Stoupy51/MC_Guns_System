
#> mgs:v5.10.0/multiplayer/gamemodes/demo/site_defuse_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/demo/tick [ as @e[tag=mgs.demo_obj,scores={mgs.demo_state=1}] & at @s ]
#

# The defending side alone: an attacker crouched by their own bomb is not defusing it.
execute if score @s mgs.demo_owner matches 1 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=2},predicate=mgs:v5.10.0/is_sneaking,gamemode=!spectator,distance=..3.0] add mgs.demo_defuser
execute if score @s mgs.demo_owner matches 2 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=1},predicate=mgs:v5.10.0/is_sneaking,gamemode=!spectator,distance=..3.0] add mgs.demo_defuser
execute store result score #demo_ch mgs.data if entity @a[tag=mgs.demo_defuser]
# #demo_ch counts defusers and is only tested against zero.
execute if score #demo_ch mgs.data matches 0 run scoreboard players set @s mgs.demo_prog 0
execute if score #demo_ch mgs.data matches 1.. run scoreboard players operation @s mgs.demo_prog += #tick_delta mgs.data

scoreboard players operation #demo_prog_shown mgs.data = @s mgs.demo_prog
execute if score #demo_ch mgs.data matches 1.. run function mgs:v5.10.0/multiplayer/gamemodes/demo/show_defuse

execute if score @s mgs.demo_prog matches 100.. run function mgs:v5.10.0/multiplayer/gamemodes/demo/site_defused
tag @a remove mgs.demo_defuser

