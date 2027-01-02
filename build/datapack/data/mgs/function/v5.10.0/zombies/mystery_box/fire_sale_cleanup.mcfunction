
#> mgs:v5.10.0/zombies/mystery_box/fire_sale_cleanup
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/fire_sale_end
#			mgs:v5.10.0/zombies/mystery_box/reset_one 60t [ scheduled ]
#

execute if score #zb_fire_sale_timer mgs.data matches 1.. run return fail
execute as @e[tag=mgs.mb_temp,tag=mgs.mb_base] at @s unless entity @e[tag=mgs.mb_display,distance=..3] run function mgs:v5.10.0/zombies/mystery_box/sale_box_vanish
function mgs:v5.10.0/zombies/mystery_box/refresh_disabled

