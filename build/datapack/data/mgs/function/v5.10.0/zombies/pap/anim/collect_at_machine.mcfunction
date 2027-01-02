
#> mgs:v5.10.0/zombies/pap/anim/collect_at_machine
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/anim/collect [ at @s ]
#

execute store result storage mgs:temp _pap_c.id int 1 run scoreboard players get @s mgs.zb.pap.id
function mgs:v5.10.0/zombies/pap/anim/collect_lookup with storage mgs:temp _pap_c

