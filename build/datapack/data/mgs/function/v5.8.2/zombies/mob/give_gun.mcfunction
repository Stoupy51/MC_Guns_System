
#> mgs:v5.8.2/zombies/mob/give_gun
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/zombies/mob/arm with storage mgs:temp _mob.gun
#
# @args		id (unknown)
#

$loot replace entity @s weapon.mainhand loot mgs:i/$(id)

