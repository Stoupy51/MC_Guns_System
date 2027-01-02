
#> mgs:v5.10.0/lobby/missions/leave
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/leave_games
#

function mgs:v5.10.0/missions/reset_player
tellraw @a[scores={mgs.mi.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"selector":"@s"},[{"text":" ","color":"gray"}, {"translate":"mgs.went_back_to_the_lobby","fallback":"went back to the lobby."}]]
execute unless entity @a[scores={mgs.mi.in_game=1}] unless data storage mgs:missions game{state:"lobby"} run function mgs:v5.10.0/missions/stop

function mgs:v5.10.0/lobby/watch/missions/invite

