
#> mgs:v5.10.0/multiplayer/release
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/stop
#			mgs:v5.10.0/multiplayer/stop 300t [ scheduled ]
#

schedule clear mgs:v5.10.0/multiplayer/release
data modify storage mgs:multiplayer game.state set value "lobby"
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.10.0/multiplayer/reset_player
scoreboard players set #mp_has_boundary mgs.data 0
scoreboard players set #mp_hosted mgs.data 0

