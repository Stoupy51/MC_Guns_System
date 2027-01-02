
#> mgs:v5.10.0/multiplayer/start
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/multiplayer/launch [ as @r[scores={mgs.lobby.queue=1}] ]
#			mgs:v5.10.0/multiplayer/host/start
#

execute unless score #in_multiplayer_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"multiplayer",fn:"mgs:v5.10.0/multiplayer/start"}

execute if data storage mgs:multiplayer game{state:"active"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.game_already_in_progress","fallback":"Game already in progress!","color":"red"}]
execute if data storage mgs:multiplayer game{state:"preparing"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.game_already_preparing","fallback":"Game already preparing!","color":"red"}]
execute if data storage mgs:multiplayer game{state:"ended"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.game_still_on_its_end_screen_press_stop_to_skip_it","fallback":"Game still on its end screen, press STOP to skip it!","color":"red"}]

# Players join a side through Manage Players or + Join.
execute unless entity @a[scores={mgs.mp.in_game=1}] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_players_have_joined_a_team_use_manage_players_first","fallback":"No players have joined a team. Use Manage Players first.","color":"red"}]

execute if data storage mgs:multiplayer game{map_id:""} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_map_selected_use_the_setup_menu_to_select_a_map","fallback":"No map selected! Use the setup menu to select a map.","color":"red"}]

function mgs:v5.10.0/multiplayer/load_map_from_storage with storage mgs:multiplayer game
execute unless score #map_load_found mgs.data matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.map_not_found_select_a_valid_map","fallback":"Map not found! Select a valid map.","color":"red"}]

data modify storage mgs:multiplayer game.map set from storage mgs:temp map_load.result
data remove storage mgs:temp map_load
function mgs:v5.10.0/shared/maps/being_edited {map:"mgs:multiplayer game.map"}
execute if score #being_edited mgs.data matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"selector":"@a[tag=mgs.map_editor]","color":"white"},{"translate":"mgs.is_editing_this_map_pick_another_one_or_wait_until_they_leave_th","fallback":" is editing this map: pick another one, or wait until they leave the editor.","color":"red"}]
# Editors who all disconnected would come back editing under the game.
execute if score #same_place mgs.data matches 1 run function mgs:v5.10.0/maps/editor/next_session

execute if data storage mgs:multiplayer game{gamemode:"dom"} unless data storage mgs:multiplayer game.map.domination[0] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.this_map_has_no_domination_points_pick_another_map_or_gamemode","fallback":"This map has no Domination points! Pick another map or gamemode.","color":"red"}]
execute if data storage mgs:multiplayer game{gamemode:"hp"} unless data storage mgs:multiplayer game.map.hardpoint[0] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.this_map_has_no_hardpoint_zones_pick_another_map_or_gamemode","fallback":"This map has no Hardpoint zones! Pick another map or gamemode.","color":"red"}]
execute if data storage mgs:multiplayer game{gamemode:"snd"} unless data storage mgs:multiplayer game.map.search_and_destroy[0] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.this_map_has_no_bomb_sites_pick_another_map_or_gamemode","fallback":"This map has no bomb sites! Pick another map or gamemode.","color":"red"}]
execute if data storage mgs:multiplayer game{gamemode:"demo"} unless data storage mgs:multiplayer game.map.search_and_destroy[0] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.this_map_has_no_bomb_sites_pick_another_map_or_gamemode","fallback":"This map has no bomb sites! Pick another map or gamemode.","color":"red"}]

execute unless data storage mgs:multiplayer game.map.respawn_commands if data storage mgs:multiplayer game.map.respawn_command[0] run data modify storage mgs:multiplayer game.map.respawn_commands set from storage mgs:multiplayer game.map.respawn_command
execute unless data storage mgs:multiplayer game.map.respawn_commands if data storage mgs:multiplayer game.map.respawn_command.command run data modify storage mgs:multiplayer game.map.respawn_commands set value []
execute unless data storage mgs:multiplayer game.map.respawn_commands[0] if data storage mgs:multiplayer game.map.respawn_command.command run data modify storage mgs:multiplayer game.map.respawn_commands append from storage mgs:multiplayer game.map.respawn_command
execute unless data storage mgs:multiplayer game.map.respawn_commands run data modify storage mgs:multiplayer game.map.respawn_commands set value []
execute unless data storage mgs:multiplayer game.map.start_commands run data modify storage mgs:multiplayer game.map.start_commands set value []

# Set state to preparing
data modify storage mgs:multiplayer game.state set value "preparing"

scoreboard players set #red mgs.mp.team 0
scoreboard players set #blue mgs.mp.team 0
scoreboard players set #mp_has_boundary mgs.data 0
scoreboard players set @a mgs.mp.kills 0
scoreboard players set @a mgs.mp.deaths 0
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.mp.death_count 0
scoreboard players reset @a mgs.mp.killed_by

scoreboard players add #mp_match mgs.data 1
scoreboard players operation @a[scores={mgs.mp.in_game=1}] mgs.mp.match = #mp_match mgs.data

# Per-match XP for the after-action line; lifetime totals stay, and so does the count of a mission under way.
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.mp.xp_session 0

# Cleared here and re-claimed by the gamemode's setup, so S&D or Demolition never inherit a stale claim.
execute store result score #mp_timer mgs.data run data get storage mgs:multiplayer game.time_limit
scoreboard players set #mp_mode_owns_timer mgs.data 0

# FFA joins everyone; otherwise each player's chosen side, auto-assigning those who opted in without one.
execute if data storage mgs:multiplayer game{gamemode:"ffa"} run team join mgs.ffa @a[scores={mgs.mp.in_game=1}]
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} as @a[scores={mgs.mp.in_game=1}] if score @s mgs.mp.team matches 1 run team join mgs.red @s
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} as @a[scores={mgs.mp.in_game=1}] if score @s mgs.mp.team matches 2 run team join mgs.blue @s
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} as @a[scores={mgs.mp.in_game=1},sort=random] unless score @s mgs.mp.team matches 1.. run function mgs:v5.10.0/multiplayer/auto_assign_team

tag @a[scores={mgs.mp.in_game=1}] add mgs.give_class_menu

execute as @a[scores={mgs.mp.in_game=1}] run gamemode spectator @s
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.10.0/multiplayer/gamemodes/zones/receive_waypoints

scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.mp.spectate_timer 0

execute unless score #any_game_active mgs.data matches 1 run function mgs:v5.10.0/shared/world_rules/save
gamerule natural_health_regeneration false
gamerule immediate_respawn true
gamerule keep_inventory true
scoreboard players set #any_game_active mgs.data 1

# hp_prev comes from the `health` criterion; a player whose score is unset syncs on their first health change.
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.last_hit 0
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.hp_prev 0
execute as @a[scores={mgs.mp.in_game=1}] run scoreboard players operation @s mgs.hp_prev = @s mgs.health

# Late joiners re-init at full stamina on their next tick.
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.stam_seen 0

# Post effects live in player NBT, so a round that ended badly could still apply them.
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.10.0/player/fx_reset

function mgs:v5.10.0/shared/load_base_coordinates {mode:"multiplayer"}

# Needs 2 points.
execute if data storage mgs:multiplayer game.map.boundaries[0] if data storage mgs:multiplayer game.map.boundaries[1] run scoreboard players set #mp_has_boundary mgs.data 1

execute if score #mp_has_boundary mgs.data matches 1 run function mgs:v5.10.0/shared/load_bounds {mode:"multiplayer"}

# A spawn or an objective summoned in an unloaded chunk would not be found, and would stay there after the match.
execute if score #mp_has_boundary mgs.data matches 1 run function mgs:v5.10.0/shared/keep_bounds {mode:"multiplayer"}

execute store result storage mgs:temp _tp.x int 1 run scoreboard players get #gm_base_x mgs.data
execute store result storage mgs:temp _tp.y int 1 run scoreboard players get #gm_base_y mgs.data
execute store result storage mgs:temp _tp.z int 1 run scoreboard players get #gm_base_z mgs.data
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.10.0/shared/tp_to_position with storage mgs:temp _tp

# External datapacks can register maps and classes.
function #mgs:multiplayer/register_maps
function #mgs:multiplayer/register_classes

schedule function mgs:v5.10.0/multiplayer/preload_complete 20t

tellraw @a[scores={mgs.mp.in_game=1..}] ["","⚔ ",{"translate":"mgs.loading_the_map","fallback":"Loading the map...","color":"yellow"}]

