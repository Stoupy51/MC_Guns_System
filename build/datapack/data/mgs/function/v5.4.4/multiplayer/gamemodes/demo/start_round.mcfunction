
#> mgs:v5.4.4/multiplayer/gamemodes/demo/start_round
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/multiplayer/gamemodes/demo/setup
#			mgs:v5.4.4/multiplayer/gamemodes/demo/next_round 60t [ scheduled ]
#

execute unless score #in_multiplayer_map mgs.data matches 1 run return run function mgs:v5.4.4/shared/enter_map {mode:"multiplayer",fn:"mgs:v5.4.4/multiplayer/gamemodes/demo/start_round"}

# A scheduled call may fire after the game ended.
execute if data storage mgs:multiplayer game{state:"lobby"} run return fail
execute if data storage mgs:multiplayer game{state:"ended"} run return fail

# The decider is announced as such but plays like any round.
tellraw @a[scores={mgs.mp.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.round_2","fallback":"Round ","color":"gold"},{"score":{"name":"#demo_round","objective":"mgs.data"},"color":"yellow"}]
execute if score #demo_round mgs.data matches 3.. run tellraw @a[scores={mgs.mp.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"⚡ ","color":"white"},{"translate":"mgs.tie_break_round_most_kills_defends","fallback":"TIE-BREAK ROUND: most kills defends!","color":"gold","bold":true}]
execute if score #demo_attackers mgs.data matches 1 run tellraw @a[scores={mgs.mp.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.red","fallback":"Red","color":"red"},[{"text":" "}, {"translate":"mgs.attacks_both_sites","fallback":"attacks both sites"}, " | "],{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" "}, {"translate":"mgs.defends_2","fallback":"defends"}]]
execute if score #demo_attackers mgs.data matches 2 run tellraw @a[scores={mgs.mp.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" "}, {"translate":"mgs.attacks_both_sites","fallback":"attacks both sites"}, " | "],{"translate":"mgs.red","fallback":"Red","color":"red"},[{"text":" "}, {"translate":"mgs.defends_2","fallback":"defends"}]]
playsound minecraft:block.note_block.harp player @a[scores={mgs.mp.in_game=1}] ~ ~ ~ 1 1.0

kill @e[tag=mgs.demo_bomb]
kill @e[tag=mgs.demo_bomb_vis]
kill @e[tag=mgs.demo_bomb_hud]
kill @e[tag=mgs.demo_wreck]
kill @e[tag=mgs.demo_rubble]
scoreboard players set @e[tag=mgs.demo_obj] mgs.demo_state 0
scoreboard players set @e[tag=mgs.demo_obj] mgs.demo_prog 0
scoreboard players set @e[tag=mgs.demo_obj] mgs.demo_fuse 0
scoreboard players set @e[tag=mgs.demo_obj] mgs.demo_owner 0
execute as @e[tag=mgs.demo_obj] at @s run function mgs:v5.4.4/multiplayer/gamemodes/demo/restore_site

# Same length every round; it stops while a bomb is down, hence this mode owns #mp_timer.
scoreboard players set #demo_timer mgs.data 3600
scoreboard players operation #mp_timer mgs.data = #demo_timer mgs.data

# Every attacker carries a bomb on every respawn, so no carry, drop or pickup machinery: the tag is the bomb.
tag @a remove mgs.demo_atk
execute if score #demo_attackers mgs.data matches 1 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] add mgs.demo_atk
execute if score #demo_attackers mgs.data matches 2 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] add mgs.demo_atk

# Spectators are pulled out and their countdown cleared, so a death from the last round cannot respawn them mid-round.
execute as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1..2},gamemode=spectator] run spectate @s
execute as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1..2},gamemode=spectator] run gamemode adventure @s
scoreboard players set @a[scores={mgs.mp.in_game=1,mgs.mp.team=1..2}] mgs.mp.spectate_timer 0
# Spawns follow the role: once the sides are swapped each team starts at the other colour's spawns.
execute store success score #demo_home mgs.data if score #demo_attackers mgs.data = #demo_spawn_atk mgs.data
execute if score #demo_home mgs.data matches 1 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] at @s run function mgs:v5.4.4/multiplayer/pick_spawn {type:"red"}
execute if score #demo_home mgs.data matches 1 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] at @s run function mgs:v5.4.4/multiplayer/pick_spawn {type:"blue"}
execute if score #demo_home mgs.data matches 0 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] at @s run function mgs:v5.4.4/multiplayer/pick_spawn {type:"blue"}
execute if score #demo_home mgs.data matches 0 as @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] at @s run function mgs:v5.4.4/multiplayer/pick_spawn {type:"red"}
tag @e[tag=mgs.spawn_used] remove mgs.spawn_used
execute as @a[scores={mgs.mp.in_game=1,mgs.mp.team=1..2}] at @s run function mgs:v5.4.4/multiplayer/apply_class

# Last, once the sites are intact and everyone is placed.
scoreboard players set #demo_round_active mgs.data 1

