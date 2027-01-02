
#> mgs:v5.10.0/multiplayer/gamemodes/bomb/restore_blocks
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/stop
#			mgs:v5.10.0/multiplayer/gamemodes/bomb/restore_blocks
#			mgs:v5.10.0/multiplayer/gamemodes/snd/setup
#			mgs:v5.10.0/multiplayer/gamemodes/demo/setup
#

execute unless data storage mgs:multiplayer site_backups[0] run return 0
data modify storage mgs:temp _site_backup set from storage mgs:multiplayer site_backups[-1]
function mgs:v5.10.0/multiplayer/gamemodes/bomb/restore_block with storage mgs:temp _site_backup
data remove storage mgs:multiplayer site_backups[-1]
function mgs:v5.10.0/multiplayer/gamemodes/bomb/restore_blocks

