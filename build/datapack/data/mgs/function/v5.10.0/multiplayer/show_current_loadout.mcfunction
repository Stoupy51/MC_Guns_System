
#> mgs:v5.10.0/multiplayer/show_current_loadout
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/find_current_loadout with storage mgs:temp _loadout
#
# @args		main_gun (unknown)
#			name (unknown)
#

$data modify storage mgs:temp dialog.body.contents set value [{translate:"mgs.your_class",fallback:"Your class:  ",color:"gray"},["",{"translate":"mgs.picture.$(main_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"  $(name)",color:"gold"}]]

