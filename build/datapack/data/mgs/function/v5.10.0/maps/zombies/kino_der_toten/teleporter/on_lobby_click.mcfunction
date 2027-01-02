
#> mgs:v5.10.0/maps/zombies/kino_der_toten/teleporter/on_lobby_click
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/zombies/kino_der_toten/on_right_click
#

execute unless score #kino_tp_state mgs.data matches 1 run return fail

# State 2 (armed): the next theater click teleports.
scoreboard players set #kino_tp_state mgs.data 2
playsound minecraft:block.beacon.activate block @a[distance=..50] ~ ~ ~ 1 1
tellraw @a[distance=..50] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.teleporter_linked_click_the_theater_pad_again_to_teleport","fallback":"Teleporter linked! Click the theater pad again to teleport.","color":"green"}]

