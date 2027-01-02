
#> mgs:v5.10.0/missions/spawn_all_enemies
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/end_prep
#

# The armed mobs already there belong to another mode. The map's own functions summon the enemies, so only the new ones can be told apart.
tag @e[tag=mgs.armed] add mgs.other_armed

data modify storage mgs:temp _enemy_iter set from storage mgs:missions game.map.enemies
execute if data storage mgs:temp _enemy_iter[0] run function mgs:v5.10.0/missions/spawn_enemy_iter

tag @e[tag=mgs.armed,tag=!mgs.other_armed] add mgs.mission_enemy
tag @e[tag=mgs.other_armed] remove mgs.other_armed
tag @e[tag=mgs.mission_enemy] add mgs.missions_entity
team join mgs.mi_mobs @e[tag=mgs.mission_enemy]

data modify storage mgs:missions enemies set value []
execute as @e[tag=mgs.mission_enemy] at @s run function mgs:v5.10.0/missions/track_enemy

execute store result score #mi_total_enemies mgs.data if entity @e[tag=mgs.mission_enemy]
scoreboard players operation #mi_alive_seen mgs.data = #mi_total_enemies mgs.data

tellraw @a[scores={mgs.mi.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"score":{"name":"#mi_total_enemies","objective":"mgs.data"},"color":"yellow"}," ",{"translate":"mgs.enemies_spawned","fallback":"enemies spawned!","color":"gray"}]

