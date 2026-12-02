
#> mgs:v5.4.4/stats/board/zb_game_member
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/zb_game_present
#

data modify storage mgs:temp _lb_m set value {}
data modify storage mgs:temp _lb_m.uuid set from entity @s UUID
data modify storage mgs:temp _lb_m.name set value "?"
function mgs:v5.4.4/stats/board/zb_game_member_name with storage mgs:temp _lb_m
function mgs:v5.4.4/stats/board/zb_game_member_add with storage mgs:temp _lb_m

