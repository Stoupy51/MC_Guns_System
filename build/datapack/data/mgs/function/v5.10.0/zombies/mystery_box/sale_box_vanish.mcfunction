
#> mgs:v5.10.0/zombies/mystery_box/sale_box_vanish
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/fire_sale_cleanup [ as @e[tag=...] & at @s ]
#

kill @e[tag=mgs.mb_temp,distance=..3]
function mgs:v5.10.0/zombies/mystery_box/lightning
playsound mgs:zombies/mystery_box/land ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0

