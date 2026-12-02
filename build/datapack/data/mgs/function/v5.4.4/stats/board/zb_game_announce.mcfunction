
#> mgs:v5.4.4/stats/board/zb_game_announce
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/zb_game_insert with storage mgs:temp _lb_say
#
# @args		value (unknown)
#			players (unknown)
#			rank (unknown)
#

$tellraw @a[scores={mgs.zb.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.new_record","fallback":"New record! ","color":"gold","bold":true},{"text":"Round $(value) with $(players) players on this map, rank #$(rank)","color":"yellow"}]

