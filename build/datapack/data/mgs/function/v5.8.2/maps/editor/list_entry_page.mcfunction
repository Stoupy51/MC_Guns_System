
#> mgs:v5.8.2/maps/editor/list_entry_page
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/maps/editor/list_entry with storage mgs:temp map_menu
#
# @args		page (unknown)
#

$data modify storage mgs:temp dialog.actions[-1].action.command set value "/trigger mgs.player.config set $(page)"

