
#> mgs:v5.10.0/multiplayer/gamemodes/zones/receive_waypoints
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/start [ as @a[scores={mgs.mp.in_game=1}] ]
#			mgs:v5.10.0/multiplayer/join_game
#

# The locator bar shows the zones alone, from anywhere on the map. Players stop transmitting, or the dead would see them all: a spectator ignores the receive range.
attribute @s minecraft:waypoint_transmit_range base set 0
attribute @s minecraft:waypoint_receive_range base set 512
execute if data storage mgs:multiplayer game{gamemode:"ffa"} run attribute @s minecraft:waypoint_receive_range base set 0
execute if data storage mgs:multiplayer game{gamemode:"tdm"} run attribute @s minecraft:waypoint_receive_range base set 0

