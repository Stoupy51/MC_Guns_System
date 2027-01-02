
#> mgs:v5.10.0/zombies/mystery_box/reset_one
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/spin_step
#			mgs:v5.10.0/zombies/mystery_box/show_result_one
#			mgs:v5.10.0/zombies/mystery_box/collect [ as @n[tag=mgs.mb_display,distance=..3] & at @s ]
#

function mgs:v5.10.0/zombies/mystery_box/close_lid

kill @s

# A box left by a Fire Sale that ended closes, then vanishes 3 s later, as in Black Ops.
execute if score #zb_fire_sale_timer mgs.data matches ..0 if entity @e[tag=mgs.mb_temp] run schedule function mgs:v5.10.0/zombies/mystery_box/fire_sale_cleanup 60t

# A Fire Sale box is hidden again once its pull is done.
function mgs:v5.10.0/zombies/mystery_box/sync_interaction_visibility

