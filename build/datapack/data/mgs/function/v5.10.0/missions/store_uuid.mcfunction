
#> mgs:v5.10.0/missions/store_uuid
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/track_enemy
#

data modify entity @s text set value {selector:"@n[tag=mgs.tracked]"}
data modify storage mgs:missions enemies append value {}
data modify storage mgs:missions enemies[-1].uuid set from entity @s text.insertion
kill @s

