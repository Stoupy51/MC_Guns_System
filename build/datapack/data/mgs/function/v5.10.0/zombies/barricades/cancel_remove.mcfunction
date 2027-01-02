
#> mgs:v5.10.0/zombies/barricades/cancel_remove
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/barricades/handle_removing
#

# Run as the barricade display: the remover left range or died.
scoreboard players set @s mgs.zb.barricade.r_timer 0
execute as @e[tag=mgs.barricade_removing] if score @s mgs.zb.barricade.removing_id = #barricade_id mgs.data run tag @s remove mgs.barricade_removing

