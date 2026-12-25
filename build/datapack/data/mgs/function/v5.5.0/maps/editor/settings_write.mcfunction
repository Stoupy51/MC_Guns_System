
#> mgs:v5.5.0/maps/editor/settings_write
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/maps/editor/settings_apply with storage mgs:temp map_settings.target
#
# @args		mode (unknown)
#			idx (unknown)
#

$data remove storage mgs:maps $(mode)[$(idx)].time
$data modify storage mgs:maps $(mode)[$(idx)] merge from storage mgs:temp map_settings.fields
$function mgs:v5.5.0/maps/editor/list/$(mode)

