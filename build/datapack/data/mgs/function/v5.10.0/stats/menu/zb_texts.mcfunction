
#> mgs:v5.10.0/stats/menu/zb_texts
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/zb with storage mgs:temp _sv.d
#
# @args		time_h (unknown)
#			time_m (unknown)
#			accuracy_i (unknown)
#			accuracy_d (unknown)
#

$data modify storage mgs:temp _sv.d.time set value "$(time_h)h $(time_m)m"
$data modify storage mgs:temp _sv.d.accuracy set value "$(accuracy_i).$(accuracy_d)%"

