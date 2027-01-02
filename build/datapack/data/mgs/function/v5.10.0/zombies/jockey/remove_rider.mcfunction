
#> mgs:v5.10.0/zombies/jockey/remove_rider
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/jockey/clear_rider
#			mgs:v5.10.0/zombies/on_zombie_dying
#

execute on passengers if entity @s[type=minecraft:marker] run kill @s
tp @s ~ -10000 ~

