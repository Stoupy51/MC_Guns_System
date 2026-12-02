
#> mgs:v5.4.4/multiplayer/gamemodes/hp/receive_waypoints
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/multiplayer/join_game
#			mgs:v5.4.4/multiplayer/gamemodes/hp/setup [ as @a[scores={mgs.mp.in_game=1}] ]
#

# The locator bar shows the hill alone: players stop transmitting, and receive from anywhere on the map.
attribute @s minecraft:waypoint_transmit_range base set 0
attribute @s minecraft:waypoint_receive_range base set 512

