
#> mgs:v5.10.0/shared/world_rules/save
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/start
#			mgs:v5.10.0/multiplayer/start
#			mgs:v5.10.0/missions/start
#

execute store result storage mgs:data world_rules.natural_health_regeneration int 1 run gamerule natural_health_regeneration
execute store result storage mgs:data world_rules.immediate_respawn int 1 run gamerule immediate_respawn
execute store result storage mgs:data world_rules.keep_inventory int 1 run gamerule keep_inventory
execute store result storage mgs:data world_rules.spawn_mobs int 1 run gamerule spawn_mobs
execute store result storage mgs:data world_rules.spawn_wandering_traders int 1 run gamerule spawn_wandering_traders
execute store result storage mgs:data world_rules.max_entity_cramming int 1 run gamerule max_entity_cramming

