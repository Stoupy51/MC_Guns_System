
#> mgs:v5.10.0/stats/board/zb_game_announce
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/zb_game_insert with storage mgs:temp _lb_say
#
# @args		value (unknown)
#			rank (unknown)
#			players (unknown)
#

$tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.new_record","fallback":"New record! ","color":"gold","bold":true},{"text":"Round $(value), rank #$(rank) of the $(players)P records on this map","color":"yellow"}]

