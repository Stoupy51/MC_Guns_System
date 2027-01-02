
#> mgs:v5.10.0/zombies/monkey/on_throw
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/init
#

# Read by the attraction hook (grenade/tick) and by cleanup.
tag @s add mgs.monkey_bomb

# Upright on the ground, its back to the thrower.
data modify entity @s transformation.translation set value [0f,0.35f,0f]
data modify entity @s transformation.scale set value [0.7f,0.7f,0.7f]
rotate @s ~ 0

playsound mgs:zombies/monkey_bomb/ratchet ambient @a[distance=..16] ~ ~ ~
playsound mgs:zombies/monkey_bomb/throw ambient @a[distance=..16] ~ ~ ~

