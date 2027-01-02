
#> mgs:v5.10.0/multiplayer/gamemodes/demo/site_plant_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/demo/tick [ as @e[tag=mgs.demo_obj,scores={mgs.demo_state=0}] & at @s ]
#

execute store result score #demo_ch mgs.data if entity @a[tag=mgs.demo_atk,predicate=mgs:v5.10.0/is_sneaking,gamemode=!spectator,distance=..3.0]

# The += is here, not per player, so a crowd plants no faster than one attacker.
execute if score #demo_ch mgs.data matches 0 run scoreboard players set @s mgs.demo_prog 0
execute if score #demo_ch mgs.data matches 1.. run scoreboard players operation @s mgs.demo_prog += #tick_delta mgs.data

scoreboard players operation #demo_prog_shown mgs.data = @s mgs.demo_prog
execute if score #demo_ch mgs.data matches 1.. run function mgs:v5.10.0/multiplayer/gamemodes/demo/show_plant

execute if score @s mgs.demo_prog matches 50.. run function mgs:v5.10.0/multiplayer/gamemodes/demo/site_planted

