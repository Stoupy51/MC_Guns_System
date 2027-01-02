
#> mgs:v5.10.0/multiplayer/join_game
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/players/mp_to_red
#			mgs:v5.10.0/players/mp_to_blue
#			mgs:v5.10.0/players/mp_auto_one
#			mgs:v5.10.0/lobby/multiplayer/second [ as @a[scores={mgs.lobby.queue=1}] ]
#			mgs:v5.10.0/multiplayer/host/join
#

execute unless score #in_multiplayer_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"multiplayer",fn:"mgs:v5.10.0/multiplayer/join_game"}

# Require an active game
execute unless data storage mgs:multiplayer game{state:"active"} unless data storage mgs:multiplayer game{state:"preparing"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_active_game_to_join","fallback":"No active game to join!","color":"red"}]

# Prevent double-joining
execute if score @s mgs.mp.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_are_already_in_the_game","fallback":"You are already in the game!","color":"red"}]

execute if score @s mgs.mi.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]
execute if score @s mgs.zb.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]

# Tag as in-game and reset stats
scoreboard players set @s mgs.mp.in_game 1
scoreboard players operation @s mgs.mp.match = #mp_match mgs.data
scoreboard players set @s mgs.mp.kills 0
scoreboard players set @s mgs.mp.deaths 0
scoreboard players set @s mgs.mp.xp_session 0
scoreboard players set @s mgs.mp.death_count 0
scoreboard players set @s mgs.mp.spectate_timer 0
scoreboard players set @s mgs.last_hit 0
execute store result score @s mgs.hp_prev run data get entity @s Health 1

execute if data storage mgs:multiplayer game{gamemode:"ffa"} run team join mgs.ffa @s
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} unless score @s mgs.mp.team matches 1.. run function mgs:v5.10.0/multiplayer/auto_assign_team

# Setup player
gamemode adventure @s

function mgs:v5.10.0/multiplayer/gamemodes/zones/receive_waypoints
execute if data storage mgs:multiplayer game{gamemode:"snd"} run function mgs:v5.10.0/multiplayer/gamemodes/snd/late_join
execute if data storage mgs:multiplayer game{gamemode:"demo"} if score @s mgs.mp.team = #demo_attackers mgs.data run tag @s add mgs.demo_atk

# Reset stamina so the stamina system re-inits this player at full (it owns the hunger bar)
scoreboard players set @s mgs.stam_seen 0

tag @s add mgs.give_class_menu
function mgs:v5.10.0/multiplayer/apply_class
function mgs:v5.10.0/multiplayer/select_class

# Teleport to spawn
function mgs:v5.10.0/multiplayer/respawn_tp

# Call map join script (executed as the joining player)
function mgs:v5.10.0/shared/maps/call_script_at_base {mode:"multiplayer",script:"join"}

# Announce
tellraw @a[scores={mgs.mp.in_game=1..}] ["",["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"yellow"}],[{"text":" ","color":"yellow"}, {"translate":"mgs.joined_the_game","fallback":"joined the game!"}]]

