
#> mgs:v5.10.0/multiplayer/gamemodes/bomb/restore_block
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/bomb/restore_blocks with storage mgs:temp _site_backup
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			slot (unknown)
#			dimension (unknown)
#

$execute positioned $(x) $(y) $(z) run clone from minecraft:overworld $(slot) 310 1601 $(slot) 311 1601 to $(dimension) ~ ~ ~ strict
$execute if data storage mgs:temp _site_backup{added:1b} in $(dimension) positioned $(x) $(y) $(z) run forceload remove ~ ~

