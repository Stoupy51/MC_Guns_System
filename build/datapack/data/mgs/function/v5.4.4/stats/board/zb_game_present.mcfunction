
#> mgs:v5.4.4/stats/board/zb_game_present
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/zb_game with storage mgs:temp _lb
#
# @args		dimension (unknown)
#

$execute in $(dimension) positioned 0 0 0 as @a[scores={mgs.zb.in_game=1},distance=0..] run function mgs:v5.4.4/stats/board/zb_game_member

