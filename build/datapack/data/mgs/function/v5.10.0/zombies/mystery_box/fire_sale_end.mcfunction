
#> mgs:v5.10.0/zombies/mystery_box/fire_sale_end
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/powerups/fire_sale_tick
#

tag @e[tag=mgs.mb_fs_active] remove mgs.mb_fs_active
# Boxes with a pull in progress stay reachable, so buyers can still collect.
function mgs:v5.10.0/zombies/mystery_box/sync_interaction_visibility
function mgs:v5.10.0/zombies/mystery_box/fire_sale_cleanup

