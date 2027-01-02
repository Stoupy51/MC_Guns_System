
#> mgs:v5.10.0/multiplayer/reset_player
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/players/mp_remove
#			mgs:v5.10.0/multiplayer/release [ as @a[scores={mgs.mp.in_game=1}] ]
#			mgs:v5.10.0/stats/login
#			mgs:v5.10.0/lobby/multiplayer/leave
#			mgs:v5.10.0/multiplayer/host/join
#			mgs:v5.10.0/multiplayer/host/leave
#

attribute @s minecraft:movement_speed base reset
attribute @s minecraft:jump_strength base reset
attribute @s minecraft:waypoint_receive_range base reset
attribute @s minecraft:waypoint_transmit_range base reset
effect clear @s darkness
effect clear @s blindness
effect clear @s night_vision
gamemode adventure @s[gamemode=spectator]

# The deciding kill's victim still shows its respawn countdown.
title @s clear

team leave @s
function mgs:v5.10.0/lobby/return
scoreboard players set @s mgs.mp.team 0
scoreboard players set @s mgs.mp.spectate_timer 0
scoreboard players set @s mgs.mp.in_game 0
tag @s remove mgs.give_class_menu
tag @s remove mgs.kc_viewer

# Search & Destroy and Demolition: whoever leaves with the bomb drops it (see snd/recover_bomb).
tag @s remove mgs.snd_carrier
tag @s remove mgs.snd_alive
tag @s remove mgs.demo_atk

