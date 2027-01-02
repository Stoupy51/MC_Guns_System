
#> mgs:v5.10.0/shared/set_gauge
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/actionbar/add_reload with storage mgs:temp gauge
#			mgs:v5.10.0/zombies/barricades/on_repairer_valid with storage mgs:temp gauge
#			mgs:v5.10.0/zombies/revive/show_bleeding with storage mgs:temp gauge
#			mgs:v5.10.0/zombies/revive/solo_qr_tick with storage mgs:temp gauge
#			mgs:v5.10.0/zombies/revive/show_reviver_bar_normal with storage mgs:temp gauge
#			mgs:v5.10.0/zombies/revive/show_reviver_bar_quick with storage mgs:temp gauge
#			mgs:v5.10.0/multiplayer/gamemodes/snd/try_plant with storage mgs:temp gauge
#			mgs:v5.10.0/multiplayer/gamemodes/snd/try_defuse with storage mgs:temp gauge
#			mgs:v5.10.0/multiplayer/gamemodes/demo/show_plant with storage mgs:temp gauge
#			mgs:v5.10.0/multiplayer/gamemodes/demo/show_defuse with storage mgs:temp gauge
#
# @args		steps (unknown)
#

$data modify storage mgs:temp gauge.text set value {"translate":"mgs.gauge.$(steps)","fallback":"","font":"mgs:gauge","shadow_color":0}

