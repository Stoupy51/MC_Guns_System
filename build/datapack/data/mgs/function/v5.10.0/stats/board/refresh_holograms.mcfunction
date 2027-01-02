
#> mgs:v5.10.0/stats/board/refresh_holograms
#
# @executed	in mgs:multiplayer
#
# @within	mgs:v5.10.0/load/confirm_load [ in mgs:multiplayer ]
#			mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/login_as
#			mgs:v5.10.0/stats/zb/game_end
#			mgs:v5.10.0/stats/mp/game_end
#			mgs:v5.10.0/stats/mi/game_end
#			mgs:v5.10.0/stats/admin/reset_board
#			mgs:v5.10.0/stats/board/forget
#

kill @e[type=minecraft:text_display,tag=mgs.lb_text]

