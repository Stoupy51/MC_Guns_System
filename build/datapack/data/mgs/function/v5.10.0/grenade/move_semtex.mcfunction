
#> mgs:v5.10.0/grenade/move_semtex
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/tick
#

# Sticks to the first surface or entity; its thrower is left out while it leaves their hands.
scoreboard players remove @s mgs.grenade_launch 1
execute if score @s mgs.grenade_launch matches 0.. run function mgs:v5.10.0/projectile/tag_shooter
function #bs.move:apply_vel {scale:0.001,with:{blocks:true,entities:"!mgs.temp_shooter",ignored_blocks:"#mgs:v5.10.0/projectile_pass_through",on_collision:"function mgs:v5.10.0/grenade/on_stick"}}
tag @e[tag=mgs.temp_shooter] remove mgs.temp_shooter

# white_smoke, which the shader marker detection does not mistake for a marker.
particle white_smoke ~ ~ ~ 0.05 0.05 0.05 0.01 1 force @a[distance=..64]

scoreboard players operation @s mgs.data -= #tick_delta mgs.data

execute if score @s mgs.data matches ..0 at @s run function mgs:v5.10.0/grenade/detonate

