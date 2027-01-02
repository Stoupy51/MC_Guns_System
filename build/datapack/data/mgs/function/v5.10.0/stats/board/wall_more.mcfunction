
#> mgs:v5.10.0/stats/board/wall_more
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/render_next with storage mgs:temp _lb_row
#			mgs:v5.10.0/stats/board/wall_names with storage mgs:temp _lb_row
#
# @args		more (unknown)
#

$data modify storage mgs:temp _lb_lines append value {text:" +$(more)",color:"yellow"}

