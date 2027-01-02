
#> mgs:v5.10.0/zombies/pap/anim/step
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/game_tick [ at @s ]
#			mgs:v5.10.0/zombies/pap/anim/step_timeslip
#

scoreboard players remove @s mgs.pap_anim 1

execute if score @s mgs.pap_anim matches 298 run function mgs:v5.10.0/zombies/pap/anim/trigger_going_in

execute if score @s mgs.pap_anim matches 281..297 run function mgs:v5.10.0/zombies/pap/anim/going_in

execute if score @s mgs.pap_anim matches 280 run function mgs:v5.10.0/zombies/pap/anim/trigger_inside

execute if score @s mgs.pap_anim matches 225..279 run function mgs:v5.10.0/zombies/pap/anim/inside

execute if score @s mgs.pap_anim matches 252 run function mgs:v5.10.0/zombies/pap/anim/apply_cosmetics

execute if score @s mgs.pap_anim matches 225 run function mgs:v5.10.0/zombies/pap/anim/trigger_coming_out

execute if score @s mgs.pap_anim matches 206..219 run function mgs:v5.10.0/zombies/pap/anim/coming_out

execute if score @s mgs.pap_anim matches 205 run function mgs:v5.10.0/zombies/pap/anim/trigger_retreat
execute if score @s mgs.pap_anim matches 1..205 run function mgs:v5.10.0/zombies/pap/anim/retreat

execute if score @s mgs.pap_anim matches 0 run function mgs:v5.10.0/zombies/pap/anim/retreat_finish

