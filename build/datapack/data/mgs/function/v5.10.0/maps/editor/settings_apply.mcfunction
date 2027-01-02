
#> mgs:v5.10.0/maps/editor/settings_apply
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/maps/editor/map/settings {name:\"$(name)\",description:\"$(description)\",dimension:\"$(dimension)\",x:$(x),y:$(y),z:$(z),time:\"$(time)\"}
#
# @args		name (string)
#			description (string)
#			dimension (string)
#			x (unknown)
#			y (unknown)
#			z (unknown)
#			time (string)
#

$data modify storage mgs:temp map_settings.fields set value {name:"$(name)",description:"$(description)",dimension:"$(dimension)",base_coordinates:[$(x),$(y),$(z)],time:"$(time)"}
data remove storage mgs:temp map_settings.fields{time:"unchanged"}.time
function mgs:v5.10.0/maps/editor/on_selected {run:"settings_write"}

