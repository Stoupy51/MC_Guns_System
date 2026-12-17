
#> mgs:v5.4.5/multiplayer/game_draw
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/multiplayer/time_up
#			mgs:v5.4.5/multiplayer/gamemodes/demo/next_round
#

tellraw @a[scores={mgs.mp.in_game=1}] ["","🤝 ",{"translate":"mgs.draw","fallback":"Draw!","color":"gold","bold":true}]
function mgs:v5.4.5/multiplayer/request_end

