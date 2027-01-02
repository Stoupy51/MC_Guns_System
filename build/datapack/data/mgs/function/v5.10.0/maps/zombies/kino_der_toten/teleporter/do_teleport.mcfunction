
#> mgs:v5.10.0/maps/zombies/kino_der_toten/teleporter/do_teleport
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/zombies/kino_der_toten/teleporter/activating_tick
#

# In-game players within 3 blocks go to the projection room, not one who left the server there last time.
tag @a remove mgs.kino.in_tp
tag @a[distance=..3,scores={mgs.zb.in_game=1},gamemode=!spectator] add mgs.kino.in_tp
tag @a[tag=mgs.kino.in_tp] add mgs.zb_in_pap_room
execute positioned ~57 ~1 ~-9 run tp @a[tag=mgs.kino.in_tp] ~-22 ~6 ~0
execute as @a[tag=mgs.kino.in_tp] at @s run playsound minecraft:entity.enderman.teleport block @s ~ ~ ~ 1 1

# State 4: 30 s in the projection room.
scoreboard players set #kino_tp_state mgs.data 4
scoreboard players set #kino_tp_timer mgs.data 600

