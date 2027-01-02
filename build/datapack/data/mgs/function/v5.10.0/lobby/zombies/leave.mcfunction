
#> mgs:v5.10.0/lobby/zombies/leave
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/leave_games
#

function mgs:v5.10.0/zombies/reset_player
tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"selector":"@s"},[{"text":" ","color":"gray"}, {"translate":"mgs.went_back_to_the_lobby","fallback":"went back to the lobby."}]]
execute unless entity @a[scores={mgs.zb.in_game=1}] unless data storage mgs:zombies game{state:"lobby"} run function mgs:v5.10.0/zombies/stop

function mgs:v5.10.0/lobby/watch/zombies/invite

