
#> mgs:v5.10.0/maps/editor/settings_base
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/create/multiplayer with storage mgs:temp map_settings.base
#			mgs:v5.10.0/maps/editor/create/zombies with storage mgs:temp map_settings.base
#			mgs:v5.10.0/maps/editor/create/missions with storage mgs:temp map_settings.base
#			mgs:v5.10.0/maps/editor/map/settings with storage mgs:temp map_settings.base
#
# @args		time (string)
#			x (unknown)
#			y (unknown)
#			z (unknown)
#

$data modify storage mgs:temp dialog.inputs[{key:"time"}].options[{id:"$(time)"}].initial set value true
$data modify storage mgs:temp dialog.inputs[{key:"x"}].initial set value "$(x)"
$data modify storage mgs:temp dialog.inputs[{key:"y"}].initial set value "$(y)"
$data modify storage mgs:temp dialog.inputs[{key:"z"}].initial set value "$(z)"

