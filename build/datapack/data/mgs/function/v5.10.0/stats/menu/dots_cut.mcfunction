
#> mgs:v5.10.0/stats/menu/dots_cut
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/dots with storage mgs:temp _dots
#
# @args		key (string)
#			start (unknown)
#

$data modify storage mgs:temp _sv.d.$(key)_pad set string storage mgs:temp _dots.full $(start)

