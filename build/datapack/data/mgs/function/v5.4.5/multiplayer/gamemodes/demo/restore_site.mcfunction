
#> mgs:v5.4.5/multiplayer/gamemodes/demo/restore_site
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/multiplayer/gamemodes/demo/start_round [ as @e[tag=mgs.demo_obj] & at @s ]
#

setblock ~ ~ ~ chest
setblock ~ ~1 ~ barrier
function mgs:v5.4.5/multiplayer/gamemodes/zones/paint {color:"FFAA00"}

