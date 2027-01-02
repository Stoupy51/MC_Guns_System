
#> mgs:v5.10.0/maps/zombies/kino_der_toten/teleporter/start_link
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/zombies/kino_der_toten/teleporter/on_theater_click
#

scoreboard players set #kino_tp_state mgs.data 1
playsound minecraft:block.beacon.power_select block @a[distance=..50] ~ ~ ~ 1 1
tellraw @a[distance=..50] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.teleporter_link_started","fallback":"Teleporter link started.","color":"green"}]

