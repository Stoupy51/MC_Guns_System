
#> mgs:v5.4.4/multiplayer/gamemodes/hp/setup
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/multiplayer/start
#

tellraw @a[scores={mgs.mp.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.hardpoint_control_the_zone_to_score","fallback":"Hardpoint! Control the zone to score!","color":"yellow"}]

function mgs:v5.4.4/shared/load_base_coordinates {mode:"multiplayer"}

data modify storage mgs:multiplayer game.hp_zones set from storage mgs:multiplayer game.map.hardpoint

# 60 s per zone.
scoreboard players set #hp_rotate_timer mgs.data 1200

# For the sidebar.
scoreboard players set #hp_rotate_sec mgs.data 60

# Label of the current zone (A to E).
scoreboard players set #hp_zone_idx mgs.data 0

# Score every second.
scoreboard players set #hp_score_timer mgs.data 20

# XP throttles: the hold counter, and the once-per-hill capture flag that load_zone clears.
scoreboard players set #hp_xp_hold mgs.data 5

execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.4.4/multiplayer/gamemodes/hp/receive_waypoints

function mgs:v5.4.4/multiplayer/gamemodes/hp/load_zone

