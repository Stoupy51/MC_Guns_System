
#> mgs:v5.10.0/grenade/follow_entity
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/tick_stuck
#

tag @s add mgs.tp_me

scoreboard players operation #my_stuck mgs.data = @s mgs.stuck_id

data modify storage mgs:temp _stuck_at set from entity @s data.stuck_at
execute as @e[scores={mgs.stuck_id=1..},tag=!mgs.grenade] if score @s mgs.stuck_id = #my_stuck mgs.data at @s run function mgs:v5.10.0/grenade/carry with storage mgs:temp _stuck_at

tag @s remove mgs.tp_me

