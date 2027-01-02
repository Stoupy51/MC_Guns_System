
#> mgs:v5.10.0/zombies/mystery_box/spin_tick_one
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/tick [ as @e[tag=...] & at @s ]
#

function mgs:v5.10.0/zombies/mystery_box/spin_step

# Timeslip: two steps a tick until the result.
execute if score @s mgs.mb.timeslip matches 1 if score @s mgs.mb.anim matches 1.. at @s run function mgs:v5.10.0/zombies/mystery_box/spin_step

