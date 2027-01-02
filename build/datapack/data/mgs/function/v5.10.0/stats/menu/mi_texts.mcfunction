
#> mgs:v5.10.0/stats/menu/mi_texts
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/mi with storage mgs:temp _sv.d
#
# @args		time_h (unknown)
#			time_m (unknown)
#			kd_i (unknown)
#			kd_d (unknown)
#			accuracy_i (unknown)
#			accuracy_d (unknown)
#

$data modify storage mgs:temp _sv.d.time set value "$(time_h)h $(time_m)m"
$data modify storage mgs:temp _sv.d.kd set value "$(kd_i).$(kd_d)"
$data modify storage mgs:temp _sv.d.accuracy set value "$(accuracy_i).$(accuracy_d)%"

