
#> mgs:v5.10.0/zombies/mystery_box/fly_place
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/fly [ as @e[tag=...] ]
#

execute if score @s mgs.mb.roll matches 0 run data modify entity @s transformation.translation set from storage mgs:temp mb_flight[0].places[0]
execute if score @s mgs.mb.roll matches 1 run data modify entity @s transformation.translation set from storage mgs:temp mb_flight[0].places[1]
execute if score @s mgs.mb.roll matches 2 run data modify entity @s transformation.translation set from storage mgs:temp mb_flight[0].places[2]
execute if score @s mgs.mb.roll matches 3 run data modify entity @s transformation.translation set from storage mgs:temp mb_flight[0].places[3]

