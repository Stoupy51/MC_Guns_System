
#> mgs:v5.10.0/multiplayer/gamemodes/zones/paint
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder {color:"FFFFFF"}
#			mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder {color:"FF3B3B"}
#			mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder {color:"4A7DFF"}
#			mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder {color:"FFC23B"}
#			mgs:v5.10.0/multiplayer/gamemodes/snd/next_round {color:"FFAA00"} [ as @e[tag=mgs.snd_obj] & at @s ]
#			mgs:v5.10.0/multiplayer/gamemodes/snd/place_planted_bomb {color:"FF3B3B"}
#			mgs:v5.10.0/multiplayer/gamemodes/demo/restore_site {color:"FFAA00"}
#			mgs:v5.10.0/multiplayer/gamemodes/demo/site_planted {color:"FF3B3B"}
#			mgs:v5.10.0/multiplayer/gamemodes/demo/site_defused {color:"FFAA00"}
#			mgs:v5.10.0/multiplayer/gamemodes/demo/site_destroyed {color:"555555"}
#
# @args		color (string)
#

$execute as @e[type=minecraft:text_display,tag=mgs.zone_paint,distance=..1] run data modify entity @s text.color set value "#$(color)"
$waypoint modify @n[type=minecraft:armor_stand,tag=mgs.zone_waypoint,distance=..1] color hex $(color)

