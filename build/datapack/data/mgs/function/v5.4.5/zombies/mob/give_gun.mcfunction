
#> mgs:v5.4.5/zombies/mob/give_gun
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/mob/arm with storage mgs:temp _mob.gun
#
# @args		id (unknown)
#

$loot replace entity @s weapon.mainhand loot mgs:i/$(id)

