
#> mgs:v5.10.0/multiplayer/note_killer
#
# @executed	as the player & at current position
#
# @within	advancement mgs:v5.10.0/multiplayer/killed_by_entity
#			mgs:v5.10.0/dialog/close_then
#

advancement revoke @s only mgs:v5.10.0/multiplayer/killed_by_entity
execute unless score @s mgs.mp.in_game matches 1 unless score @s mgs.mi.in_game matches 1 run return 0
# A mission enemy has no bs.id until it kills someone.
execute on attacker unless score @s bs.id matches 0.. run function #bs.id:give_suid
execute store result score @s mgs.mp.killed_by on attacker run scoreboard players get @s bs.id

