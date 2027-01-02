
#> mgs:v5.10.0/multiplayer/editor/points_pips
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/recompute_points with storage mgs:temp _dlg
#
# @args		used (unknown)
#			end (unknown)
#

data modify storage mgs:temp _pips set value "AAAAAAAAAABBBBBBBBBB"
$data modify storage mgs:temp _dlg.pips set string storage mgs:temp _pips $(used) $(end)

