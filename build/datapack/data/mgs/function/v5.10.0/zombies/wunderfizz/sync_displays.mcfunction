
#> mgs:v5.10.0/zombies/wunderfizz/sync_displays
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/power/turn_on
#			mgs:v5.10.0/zombies/wunderfizz/setup
#			mgs:v5.10.0/zombies/wunderfizz/do_relocate
#			mgs:v5.10.0/zombies/save/restore_wunderfizz
#

execute as @e[tag=mgs.wf_display] run function mgs:v5.10.0/zombies/wunderfizz/set_display_disabled
scoreboard players set #wf_active_id mgs.data -1
execute as @n[tag=mgs.wf_active] run scoreboard players operation #wf_active_id mgs.data = @s mgs.zb.wf.id
scoreboard players set #wf_off mgs.data 0
execute if score @n[tag=mgs.wf_active] mgs.zb.wf.power matches 1 unless score #zb_power mgs.data matches 1 run scoreboard players set #wf_off mgs.data 1

execute if score #wf_off mgs.data matches 0 as @e[tag=mgs.wf_display] if score @s mgs.zb.wf.id = #wf_active_id mgs.data run function mgs:v5.10.0/zombies/wunderfizz/set_display_live
execute if score #wf_off mgs.data matches 0 as @e[tag=mgs.wf_display] run data remove entity @s brightness
execute if score #wf_off mgs.data matches 1 as @e[tag=mgs.wf_display] run data modify entity @s brightness set value {sky:0,block:1}

