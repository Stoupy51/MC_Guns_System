
#> mgs:v5.6.0/zombies/mystery_box/spin_tick_one
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/mystery_box/tick [ as @e[tag=...] & at @s ]
#

scoreboard players remove @s mgs.mb.anim 1

# Timeslip: 2x spin speed, only inside the cycling phase (1..103): anim stays even,
# so the doubled step passes by the float-up at 100, lands exactly on 0 and never reaches the reset window.
execute if score @s mgs.mb.timeslip matches 1 if score @s mgs.mb.anim matches 1..103 run scoreboard players remove @s mgs.mb.anim 1

# Once players see the display inside the box: a client that gets both at once shows it straight at the top.
execute if score @s mgs.mb.anim matches 100 run function mgs:v5.6.0/zombies/mystery_box/display_float

# Random items, slowing down in stages.
execute if score @s mgs.mb.anim matches 1.. run function mgs:v5.6.0/zombies/mystery_box/cycle_step_one

execute if score @s mgs.mb.anim matches 0 run function mgs:v5.6.0/zombies/mystery_box/show_result_one

# The pickup window ends at -150.
execute if score @s mgs.mb.anim matches ..-150 run function mgs:v5.6.0/zombies/mystery_box/reset_one

