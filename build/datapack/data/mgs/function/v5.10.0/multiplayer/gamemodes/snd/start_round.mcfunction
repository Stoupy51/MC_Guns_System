
#> mgs:v5.10.0/multiplayer/gamemodes/snd/start_round
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/setup
#			mgs:v5.10.0/multiplayer/gamemodes/snd/next_round 60t [ scheduled ]
#

execute unless score #in_multiplayer_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"multiplayer",fn:"mgs:v5.10.0/multiplayer/gamemodes/snd/start_round"}

# A scheduled call may fire after the game ended.
execute if data storage mgs:multiplayer game{state:"lobby"} run return fail
execute if data storage mgs:multiplayer game{state:"ended"} run return fail

tellraw @a[scores={mgs.mp.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.round_2","fallback":"Round ","color":"gold"},{"score":{"name":"#snd_round","objective":"mgs.data"},"color":"yellow"}]

execute if score #snd_attackers mgs.data matches 1 run tellraw @a[scores={mgs.mp.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.red","fallback":"Red","color":"red"},[{"text":" "}, {"translate":"mgs.attacks","fallback":"attacks"}, " | "],{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" "}, {"translate":"mgs.defends_2","fallback":"defends"}]]
execute if score #snd_attackers mgs.data matches 2 run tellraw @a[scores={mgs.mp.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" "}, {"translate":"mgs.attacks","fallback":"attacks"}, " | "],{"translate":"mgs.red","fallback":"Red","color":"red"},[{"text":" "}, {"translate":"mgs.defends_2","fallback":"defends"}]]
playsound minecraft:block.note_block.harp player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 1.0

scoreboard players set #snd_bomb_state mgs.data 0
scoreboard players set #snd_bomb_timer mgs.data 0
scoreboard players set #snd_plant_progress mgs.data 0
scoreboard players set #snd_defuse_progress mgs.data 0

# The HUD clock too, so the 3 s gap already shows 2:30.
scoreboard players set #snd_round_timer mgs.data 3000
scoreboard players set #mp_timer mgs.data 3000

# S&D deaths skip the respawn countdown: the dead stay spectators until here.
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.mp.spectate_timer 0
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.watch.id 0
title @a[scores={mgs.mp.in_game=1},gamemode=spectator] clear
execute as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1..2},gamemode=spectator] run gamemode adventure @s

tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=1..2},gamemode=!spectator] add mgs.snd_alive

# Spawns follow the role: after the halftime swap each team starts at the other colour's spawns.
execute store success score #snd_home mgs.data if score #snd_attackers mgs.data = #snd_spawn_atk mgs.data
execute if score #snd_home mgs.data matches 1 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] at @s run function mgs:v5.10.0/multiplayer/pick_spawn {type:"red"}
execute if score #snd_home mgs.data matches 1 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] at @s run function mgs:v5.10.0/multiplayer/pick_spawn {type:"blue"}
execute if score #snd_home mgs.data matches 0 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] at @s run function mgs:v5.10.0/multiplayer/pick_spawn {type:"blue"}
execute if score #snd_home mgs.data matches 0 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] at @s run function mgs:v5.10.0/multiplayer/pick_spawn {type:"red"}
tag @e[tag=mgs.spawn_used] remove mgs.spawn_used
execute as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1..2}] at @s run function mgs:v5.10.0/multiplayer/apply_class

# One bomb per round, held by nobody: collecting it gives the defenders time to set up, unlike a Counter-Strike round.
tag @a remove mgs.snd_carrier
kill @e[tag=mgs.snd_loose]
kill @e[tag=mgs.snd_carrier_label]
execute if score #snd_spawn_atk mgs.data matches 1 at @e[tag=mgs.spawn_red,limit=1] run function mgs:v5.10.0/multiplayer/gamemodes/snd/spawn_loose_bomb
execute if score #snd_spawn_atk mgs.data matches 2 at @e[tag=mgs.spawn_blue,limit=1] run function mgs:v5.10.0/multiplayer/gamemodes/snd/spawn_loose_bomb

# A map with only general spawns would otherwise start the round with no bomb.
execute unless entity @e[tag=mgs.snd_loose_at] at @e[tag=mgs.spawn_point,limit=1] run function mgs:v5.10.0/multiplayer/gamemodes/snd/spawn_loose_bomb

# Last, once everyone is tagged and placed: until then the tick judges nothing, so the gap is never read as a wipe.
scoreboard players set #snd_round_active mgs.data 1

# A round that can end the match is recorded whole.
function mgs:v5.10.0/multiplayer/kill_cam/check_window

