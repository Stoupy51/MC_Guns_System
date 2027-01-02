
#> mgs:v5.10.0/zombies/barricades/intact_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/barricades/tick [ positioned ^ ^ ^-1 ]
#			mgs:v5.10.0/zombies/barricades/intact_tick [ positioned ~ ~-1 ~ ]
#

# Upper barricades of a column share the floor-level detection.
execute positioned ~ ~-1 ~ if block ~ ~ ~ air run return run function mgs:v5.10.0/zombies/barricades/intact_tick

# Run as the intact barricade display, at it.
execute store result score #barricade_id mgs.data run scoreboard players get @s mgs.zb.barricade.id
execute store result storage mgs:temp _btick.radius int 1 run scoreboard players get @s mgs.zb.barricade.radius

function mgs:v5.10.0/zombies/barricades/freeze_zombies with storage mgs:temp _btick

execute if score @s mgs.zb.barricade.r_timer matches 1.. run function mgs:v5.10.0/zombies/barricades/handle_removing with storage mgs:temp _btick
execute if score @s mgs.zb.barricade.r_timer matches 0 if score @s mgs.zb.barricade.state matches 0 run function mgs:v5.10.0/zombies/barricades/find_remover with storage mgs:temp _btick

