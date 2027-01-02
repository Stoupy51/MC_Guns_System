
#> mgs:v5.10.0/maps/editor/name/barricade
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/refresh_marker
#

data modify entity @s data.name set value "Barricade"
data modify entity @s CustomName set from entity @s data.name

