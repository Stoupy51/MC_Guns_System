
#> mgs:v5.10.0/zombies/power/turn_on
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/power/on_activate
#			mgs:v5.10.0/zombies/save/restore
#

scoreboard players set #zb_power mgs.data 1
tag @e[type=minecraft:marker,tag=mgs.spawn_point] add mgs.spawn_powered

# Displays switch to the lit model.
execute as @e[tag=mgs.power_switch_disp] run data modify entity @s item.components."minecraft:item_model" set value "mgs:power_switch_on"
execute as @e[type=minecraft:item_display,tag=mgs.unpowered] run function mgs:v5.10.0/zombies/display/light

# One-time use: the interactions go, the displays stay.
kill @e[tag=mgs.power_switch]

function mgs:v5.10.0/shared/maps/call_script_at_base {mode:"zombies",script:"power"}

kill @e[type=minecraft:armor_stand,tag=mgs.power_waypoint]
execute as @e[type=minecraft:interaction,tag=mgs.pap_machine,scores={mgs.zb.pap.power=1}] at @s run function mgs:v5.10.0/zombies/waypoints/pack_a_punch

function mgs:v5.10.0/zombies/wunderfizz/sync_displays

