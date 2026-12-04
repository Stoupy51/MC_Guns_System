
#> mgs:v5.4.4/multiplayer/note_killer
#
# @executed	as the player & at current position
#
# @within	advancement mgs:v5.4.4/multiplayer/killed_by_entity
#			mgs:v5.4.4/dialog/close_then
#

advancement revoke @s only mgs:v5.4.4/multiplayer/killed_by_entity
execute if score @s mgs.mp.in_game matches 1 store result score @s mgs.mp.killed_by on attacker run scoreboard players get @s bs.id

