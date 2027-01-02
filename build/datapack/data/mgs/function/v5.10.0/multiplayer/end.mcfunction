
#> mgs:v5.10.0/multiplayer/end
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/game_tick
#

# A match with a kill cam waits first, with game_tick returning here every tick.
execute if score #kc_window mgs.data matches 1 unless score #kc_wait mgs.data matches 0.. run scoreboard players set #kc_wait mgs.data 60
execute if score #kc_wait mgs.data matches 60 run effect give @a[scores={mgs.mp.in_game=1}] minecraft:resistance 4 4 true
execute if score #kc_wait mgs.data matches 1.. run return run scoreboard players remove #kc_wait mgs.data 1

data modify storage mgs:multiplayer game.state set value "ended"
execute unless function mgs:v5.10.0/multiplayer/kill_cam/start run function mgs:v5.10.0/multiplayer/stop

