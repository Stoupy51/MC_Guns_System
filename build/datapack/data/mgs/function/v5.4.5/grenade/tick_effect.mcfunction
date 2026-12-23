
#> mgs:v5.4.5/grenade/tick_effect
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/grenade/tick
#

scoreboard players operation @s mgs.data -= #tick_delta mgs.data

# Most of a cloud lies within 2.5 times its particles' spread.
execute store result storage mgs:temp _smoke.spread float 0.4 run data get entity @s data.config.grenade_effect_radius
function mgs:v5.4.5/grenade/smoke_particles with storage mgs:temp _smoke

# Every 20 ticks.
scoreboard players operation #smoke_tick mgs.data = #total_tick mgs.data
scoreboard players operation #smoke_tick mgs.data %= #20 mgs.data
execute if score #smoke_tick mgs.data matches 0 run playsound minecraft:block.fire.extinguish player @a[distance=..32] ~ ~ ~ 0.3 0.5

execute if score @s mgs.data matches ..0 run function mgs:v5.4.5/grenade/delete

