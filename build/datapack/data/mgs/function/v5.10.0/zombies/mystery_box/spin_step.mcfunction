
#> mgs:v5.10.0/zombies/mystery_box/spin_step
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/spin_tick_one
#			mgs:v5.10.0/zombies/mystery_box/spin_tick_one [ at @s ]
#

scoreboard players remove @s mgs.mb.anim 1

# Rises for 3 s as in Black Ops, slowly at both ends. Smoothed from here, not from its summon, or players would see it turn like its box.
execute if score @s mgs.mb.anim matches 104 run data merge entity @s {teleport_duration:3}
execute if score @s mgs.mb.anim matches 85..104 run function mgs:v5.10.0/zombies/mystery_box/display_rise_slow
execute if score @s mgs.mb.anim matches 55..84 run function mgs:v5.10.0/zombies/mystery_box/display_rise_fast
execute if score @s mgs.mb.anim matches 45..54 run function mgs:v5.10.0/zombies/mystery_box/display_rise_slow

# Random items, slowing down in stages.
execute if score @s mgs.mb.anim matches 1.. run function mgs:v5.10.0/zombies/mystery_box/cycle_step_one

execute if score @s mgs.mb.anim matches 0 run function mgs:v5.10.0/zombies/mystery_box/show_result_one

# The pickup window ends at -150.
execute if score @s mgs.mb.anim matches ..-150 run function mgs:v5.10.0/zombies/mystery_box/reset_one

