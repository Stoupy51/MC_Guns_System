
#> mgs:v5.10.0/zombies/powerups/activate/free_pap
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/admin/powerup
#			mgs:v5.10.0/zombies/powerups/dispatch_activate
#

execute as @p[tag=mgs.pu_collecting] run function mgs:v5.10.0/zombies/pap/on_free_pap

