
#> mgs:v5.10.0/multiplayer/gamemodes/snd/tally_site
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/pick_sides [ as @e[tag=mgs.snd_obj] & at @s ]
#

execute as @e[tag=mgs.spawn_point,tag=!mgs.spawn_general,limit=1,sort=nearest] run function mgs:v5.10.0/multiplayer/gamemodes/snd/tally_site_spawn

