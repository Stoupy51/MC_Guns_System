
#> mgs:v5.5.0/multiplayer/gamemodes/demo/restore_site
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/multiplayer/gamemodes/demo/start_round [ as @e[tag=mgs.demo_obj] & at @s ]
#

setblock ~ ~ ~ chest
setblock ~ ~1 ~ barrier
function mgs:v5.5.0/multiplayer/gamemodes/zones/paint {color:"FFAA00"}

