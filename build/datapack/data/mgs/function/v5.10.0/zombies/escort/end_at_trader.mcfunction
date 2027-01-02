
#> mgs:v5.10.0/zombies/escort/end_at_trader
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/game_tick [ at @s ]
#			mgs:v5.10.0/zombies/barricades/freeze_zombies
#

scoreboard players operation #zb_escort_id mgs.data = @s mgs.zb.escort_id
execute as @e[tag=mgs.zb_escorted,distance=..8,predicate=mgs:v5.10.0/zombies/escort/id_match] run function mgs:v5.10.0/zombies/escort/detach
function mgs:v5.10.0/zombies/escort/discard_trader

