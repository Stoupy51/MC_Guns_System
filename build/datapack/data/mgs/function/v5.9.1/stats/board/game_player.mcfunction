
#> mgs:v5.9.1/stats/board/game_player
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/stats/board/zb_game_present
#			mgs:v5.9.1/stats/board/mi_game_present
#

data modify storage mgs:temp _lb_m set value {name:"?"}
data modify storage mgs:temp _lb_m.uuid set from entity @s UUID
function mgs:v5.9.1/stats/board/member

