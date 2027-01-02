
#> mgs:v5.10.0/missions/start
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/missions/launch [ as @r[scores={mgs.lobby.queue=3}] ]
#

execute unless score #in_missions_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"missions",fn:"mgs:v5.10.0/missions/start"}

execute if data storage mgs:missions game{state:"active"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.mission_already_in_progress","fallback":"Mission already in progress!","color":"red"}]
execute if data storage mgs:missions game{state:"preparing"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.mission_already_preparing","fallback":"Mission already preparing!","color":"red"}]
execute if data storage mgs:missions game{state:"ended"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.mission_still_on_its_end_screen_press_stop_to_skip_it","fallback":"Mission still on its end screen, press STOP to skip it!","color":"red"}]

# Players join through Manage Players or + Join.
execute unless entity @a[scores={mgs.mi.in_game=1}] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_players_have_joined_the_mission_use_manage_players_first","fallback":"No players have joined the mission. Use Manage Players first.","color":"red"}]

execute if data storage mgs:missions game{map_id:""} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_map_selected_use_the_setup_menu_to_select_a_map","fallback":"No map selected! Use the setup menu to select a map.","color":"red"}]

function mgs:v5.10.0/missions/load_map_from_storage with storage mgs:missions game
execute unless score #map_load_found mgs.data matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.map_not_found_select_a_valid_map","fallback":"Map not found! Select a valid map.","color":"red"}]

data modify storage mgs:missions game.map set from storage mgs:temp map_load.result
data remove storage mgs:temp map_load
function mgs:v5.10.0/shared/maps/being_edited {map:"mgs:missions game.map"}
execute if score #being_edited mgs.data matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"selector":"@a[tag=mgs.map_editor]","color":"white"},{"translate":"mgs.is_editing_this_map_pick_another_one_or_wait_until_they_leave_th","fallback":" is editing this map: pick another one, or wait until they leave the editor.","color":"red"}]
# Editors who all disconnected would come back editing under the game.
execute if score #same_place mgs.data matches 1 run function mgs:v5.10.0/maps/editor/next_session

execute unless data storage mgs:missions game.map.respawn_commands if data storage mgs:missions game.map.respawn_command[0] run data modify storage mgs:missions game.map.respawn_commands set from storage mgs:missions game.map.respawn_command
execute unless data storage mgs:missions game.map.respawn_commands if data storage mgs:missions game.map.respawn_command.command run data modify storage mgs:missions game.map.respawn_commands set value []
execute unless data storage mgs:missions game.map.respawn_commands[0] if data storage mgs:missions game.map.respawn_command.command run data modify storage mgs:missions game.map.respawn_commands append from storage mgs:missions game.map.respawn_command
execute unless data storage mgs:missions game.map.respawn_commands run data modify storage mgs:missions game.map.respawn_commands set value []
execute unless data storage mgs:missions game.map.start_commands run data modify storage mgs:missions game.map.start_commands set value []

# Set state to preparing
data modify storage mgs:missions game.state set value "preparing"

# in_game is the opt-in flag, so it stays.
scoreboard players set #mi_timer mgs.data 0
scoreboard players set #mi_total_enemies mgs.data 0
scoreboard players set #mi_has_boundary mgs.data 0
scoreboard players set @a mgs.mi.kills 0
scoreboard players set @a mgs.mi.deaths 0
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.mp.xp_session 0
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.mp.spectate_timer 0

# deathCount keeps counting outside games: a lobby death would fire missions/on_respawn the moment the state turns active.
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.mp.death_count 0

scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.mp.team 1
team join mgs.missions @a[scores={mgs.mi.in_game=1}]

tag @a[scores={mgs.mi.in_game=1}] add mgs.give_class_menu

# Baseline for the per-mission kill count.
execute as @a[scores={mgs.mi.in_game=1}] run scoreboard players operation @s mgs.mi.kill_base = @s mgs.mi.kill_total

execute as @a[scores={mgs.mi.in_game=1}] run gamemode spectator @s

execute unless score #any_game_active mgs.data matches 1 run function mgs:v5.10.0/shared/world_rules/save
gamerule natural_health_regeneration false
gamerule immediate_respawn true
gamerule keep_inventory true
scoreboard players set #any_game_active mgs.data 1

# hp_prev comes from the `health` criterion; a player whose score is unset syncs on their first health change.
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.last_hit 0
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.hp_prev 0
execute as @a[scores={mgs.mi.in_game=1}] run scoreboard players operation @s mgs.hp_prev = @s mgs.health

# Late joiners re-init at full stamina on their next tick.
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.stam_seen 0

# Post effects live in player NBT, so a round that ended badly could still apply them.
execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.10.0/player/fx_reset

function mgs:v5.10.0/shared/load_base_coordinates {mode:"missions"}

# Needs 2 points.
execute if data storage mgs:missions game.map.boundaries[0] if data storage mgs:missions game.map.boundaries[1] run scoreboard players set #mi_has_boundary mgs.data 1

execute if score #mi_has_boundary mgs.data matches 1 run function mgs:v5.10.0/shared/load_bounds {mode:"missions"}

execute if score #mi_has_boundary mgs.data matches 1 run function mgs:v5.10.0/shared/keep_bounds {mode:"missions"}

# An enemy left in an unloaded chunk would be missing from the count, and stay there after the mission.
data modify storage mgs:temp _chunk.mode set value "missions"
data modify storage mgs:temp _enemy_iter set from storage mgs:missions game.map.enemies
execute if data storage mgs:temp _enemy_iter[0] run function mgs:v5.10.0/missions/load_enemy_iter

execute store result storage mgs:temp _tp.x int 1 run scoreboard players get #gm_base_x mgs.data
execute store result storage mgs:temp _tp.y int 1 run scoreboard players get #gm_base_y mgs.data
execute store result storage mgs:temp _tp.z int 1 run scoreboard players get #gm_base_z mgs.data
execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.10.0/shared/tp_to_position with storage mgs:temp _tp

schedule function mgs:v5.10.0/missions/preload_complete 20t

tellraw @a[scores={mgs.mi.in_game=1..}] ["",{"text":"","color":"aqua","bold":true},"🎯 ",{"translate":"mgs.loading_mission_area","fallback":"Loading mission area...","color":"yellow"}]

