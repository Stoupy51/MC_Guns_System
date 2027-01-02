
#> mgs:v5.10.0/maps/zombies/kino_der_toten/meteorite/play_song
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/zombies/kino_der_toten/meteorite/on_click
#

execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/music/115_song record @s ~ ~ ~ 0.2 1

# Reset so the song can be replayed.
tag @e[tag=mgs.kino.met_active] remove mgs.kino.met_active
scoreboard players set #kino_met_count mgs.data 0

