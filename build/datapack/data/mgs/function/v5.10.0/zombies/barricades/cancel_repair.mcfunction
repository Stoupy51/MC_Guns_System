
#> mgs:v5.10.0/zombies/barricades/cancel_repair
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/barricades/handle_repair
#

# Run as the barricade display: the repairer stopped sneaking or left range.
scoreboard players set @s mgs.zb.barricade.rp_timer 0
execute as @a[tag=mgs.barricade_repairing] if score @s mgs.zb.barricade.repairing_id = #barricade_id mgs.data run tag @s remove mgs.barricade_repairing

