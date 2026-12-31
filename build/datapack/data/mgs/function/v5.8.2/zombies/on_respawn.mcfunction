
#> mgs:v5.8.2/zombies/on_respawn
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.8.2/player/tick
#			mgs:v5.8.2/dialog/close_then
#

scoreboard players set @s mgs.mp.death_count 0
function mgs:v5.8.2/multiplayer/return_to_death_spot
execute at @s run function mgs:v5.8.2/zombies/revive/on_down

