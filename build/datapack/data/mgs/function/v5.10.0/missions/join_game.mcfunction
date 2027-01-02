
#> mgs:v5.10.0/missions/join_game
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/players/mi_join
#			mgs:v5.10.0/lobby/missions/second [ as @a[scores={mgs.lobby.queue=3}] ]
#

execute unless score #in_missions_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"missions",fn:"mgs:v5.10.0/missions/join_game"}

# Require an active game
execute unless data storage mgs:missions game{state:"active"} unless data storage mgs:missions game{state:"preparing"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_active_mission_to_join","fallback":"No active mission to join!","color":"red"}]

# Prevent double-joining
execute if score @s mgs.mi.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_are_already_in_the_mission","fallback":"You are already in the mission!","color":"red"}]

execute if score @s mgs.mp.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]
execute if score @s mgs.zb.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]

# Tag as in-game and reset stats
scoreboard players set @s mgs.mi.in_game 1
scoreboard players set @s mgs.mp.team 1
team join mgs.missions @s
scoreboard players set @s mgs.mi.kills 0
scoreboard players operation @s mgs.mi.kill_base = @s mgs.mi.kill_total
scoreboard players set @s mgs.mi.deaths 0
scoreboard players set @s mgs.mp.xp_session 0
scoreboard players set @s mgs.mp.death_count 0
scoreboard players set @s mgs.mp.spectate_timer 0

# Setup player
gamemode adventure @s

# Reset stamina so the stamina system re-inits this player at full (it owns the hunger bar)
scoreboard players set @s mgs.stam_seen 0

tag @s add mgs.give_class_menu
function mgs:v5.10.0/multiplayer/apply_class
function mgs:v5.10.0/multiplayer/select_class

item replace entity @s hotbar.3 with compass[custom_data={mgs:{compass:true}}]

# Teleport to spawn
function mgs:v5.10.0/missions/respawn_tp

# Call map join script (executed as the joining player)
function mgs:v5.10.0/shared/maps/call_script_at_base {mode:"missions",script:"join"}

# Announce
tellraw @a[scores={mgs.mi.in_game=1..}] ["",["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"green"}],[{"text":" ","color":"green"}, {"translate":"mgs.joined_the_mission","fallback":"joined the mission!"}]]

