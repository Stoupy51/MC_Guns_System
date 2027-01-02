
#> mgs:v5.10.0/shared/world_rules/restore
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/stop
#			mgs:v5.10.0/multiplayer/stop
#			mgs:v5.10.0/missions/stop
#

execute if data storage mgs:data world_rules{natural_health_regeneration:0} run gamerule natural_health_regeneration false
execute if data storage mgs:data world_rules{natural_health_regeneration:1} run gamerule natural_health_regeneration true
execute if data storage mgs:data world_rules{immediate_respawn:0} run gamerule immediate_respawn false
execute if data storage mgs:data world_rules{immediate_respawn:1} run gamerule immediate_respawn true
execute if data storage mgs:data world_rules{keep_inventory:0} run gamerule keep_inventory false
execute if data storage mgs:data world_rules{keep_inventory:1} run gamerule keep_inventory true
execute if data storage mgs:data world_rules{spawn_mobs:0} run gamerule spawn_mobs false
execute if data storage mgs:data world_rules{spawn_mobs:1} run gamerule spawn_mobs true
execute if data storage mgs:data world_rules{spawn_wandering_traders:0} run gamerule spawn_wandering_traders false
execute if data storage mgs:data world_rules{spawn_wandering_traders:1} run gamerule spawn_wandering_traders true
function mgs:v5.10.0/shared/world_rules/restore_cramming with storage mgs:data world_rules
data remove storage mgs:data world_rules

