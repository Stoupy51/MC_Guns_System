
#> mgs:v5.10.0/zombies/mystery_box/summon_sale_box
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/summon_sale_boxes [ as @e[tag=...] & at @s & positioned ~ ~-0.9 ~ ]
#

function mgs:v5.10.0/zombies/mystery_box/summon_presence {extra_tags:',"mgs.mb_temp"'}
playsound mgs:zombies/mystery_box/land ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0

