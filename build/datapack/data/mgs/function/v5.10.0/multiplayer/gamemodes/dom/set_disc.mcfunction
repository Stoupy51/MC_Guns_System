
#> mgs:v5.10.0/multiplayer/gamemodes/dom/set_disc
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/show_progress with storage mgs:temp _dom_disc
#
# @args		color (unknown)
#			scale (unknown)
#

$data merge entity @n[type=minecraft:text_display,tag=mgs.zone_disc,distance=..1] {start_interpolation:0,interpolation_duration:2,text:{color:"#$(color)"},transformation:{scale:[$(scale)f,$(scale)f,1.0f]}}

