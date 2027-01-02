
#> mgs:v5.9.1/zombies/hitbox/to_machine
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/zombies/hitbox/relay [ at @s ]
#

tag @s remove bs.interaction.target
tag @n[type=minecraft:interaction,tag=mgs.has_hitboxes,distance=..1] add bs.interaction.target

