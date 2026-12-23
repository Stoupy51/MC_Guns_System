
#> mgs:v5.4.5/multiplayer/editor/notify_saved
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/multiplayer/editor/save with storage mgs:temp _new_loadout
#
# @args		name (string)
#

$tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],[{"text":"","color":"white"},{"translate":"mgs.loadout_saved","fallback":"Loadout saved"},": "],{"text":"$(name)","color":"green","bold":true}]

