
#> mgs:v5.10.0/multiplayer/stop
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/end
#			mgs:v5.10.0/multiplayer/kill_cam/post_roll
#			mgs:v5.10.0/lobby/multiplayer/leave
#			mgs:v5.10.0/lobby/multiplayer/second
#			mgs:v5.10.0/multiplayer/host/stop
#

execute unless score #in_multiplayer_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"multiplayer",fn:"mgs:v5.10.0/multiplayer/stop"}

execute if data storage mgs:multiplayer game{state:"lobby"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_game_to_stop","fallback":"No game to stop!","color":"red"}]

# A match already paid and on its end screen: STOP skips the rest of the hold.
execute if data storage mgs:multiplayer game{state:"ended"} if score #mp_end_tick mgs.data matches 0 run return run function mgs:v5.10.0/multiplayer/release

function mgs:v5.10.0/multiplayer/kill_cam/cleanup

# Stopped while it prepares, a match pays and shows nothing.
execute store success score #mp_played mgs.data unless data storage mgs:multiplayer game{state:"preparing"}

# Map scripts only run during a match, so the leave script comes before the lobby state.
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.10.0/shared/maps/call_script_at_base {mode:"multiplayer",script:"leave"}

# A match that ended by itself holds its players 15 s on the stats, unless another datapack hosts it, and only the release opens the lobby.
scoreboard players set #mp_hold mgs.data 0
execute unless score #mp_hosted mgs.data matches 1 if data storage mgs:multiplayer game{state:"ended"} run scoreboard players set #mp_hold mgs.data 1
execute if score #mp_hold mgs.data matches 0 run data modify storage mgs:multiplayer game.state set value "lobby"
scoreboard players set #mp_end_tick mgs.data 0
schedule clear mgs:v5.10.0/multiplayer/end_prep

execute if data storage mgs:multiplayer game{gamemode:"ffa"} run function mgs:v5.10.0/multiplayer/gamemodes/ffa/cleanup
execute if data storage mgs:multiplayer game{gamemode:"tdm"} run function mgs:v5.10.0/multiplayer/gamemodes/tdm/cleanup
execute if data storage mgs:multiplayer game{gamemode:"dom"} run function mgs:v5.10.0/multiplayer/gamemodes/dom/cleanup
execute if data storage mgs:multiplayer game{gamemode:"hp"} run function mgs:v5.10.0/multiplayer/gamemodes/hp/cleanup
execute if data storage mgs:multiplayer game{gamemode:"snd"} run function mgs:v5.10.0/multiplayer/gamemodes/snd/cleanup
execute if data storage mgs:multiplayer game{gamemode:"demo"} run function mgs:v5.10.0/multiplayer/gamemodes/demo/cleanup
# Whatever the mode: the setup dialog can change it during a match.
function mgs:v5.10.0/multiplayer/gamemodes/bomb/restore_blocks
kill @e[tag=mgs.multiplayer_entity]
function mgs:v5.10.0/shared/release_chunks {mode:"multiplayer"}

# Every listener of the signal reads the winners, which an FFA match marks by itself. A draw has none.
execute if score #mp_played mgs.data matches 1 if score #red mgs.mp.team > #blue mgs.mp.team run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] add mgs.xp_winner
execute if score #mp_played mgs.data matches 1 if score #blue mgs.mp.team > #red mgs.mp.team run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] add mgs.xp_winner
function #mgs:multiplayer/on_game_end
tag @a remove mgs.xp_winner

scoreboard players set #any_game_active mgs.data 0
execute if data storage mgs:multiplayer game.state unless data storage mgs:multiplayer game{state:"lobby"} unless data storage mgs:multiplayer game{state:"ended"} run scoreboard players set #any_game_active mgs.data 1
execute if data storage mgs:missions game.state unless data storage mgs:missions game{state:"lobby"} run scoreboard players set #any_game_active mgs.data 1
execute if data storage mgs:zombies game.state unless data storage mgs:zombies game{state:"lobby"} run scoreboard players set #any_game_active mgs.data 1
execute if score #any_game_active mgs.data matches 0 run function mgs:v5.10.0/shared/world_rules/restore

# Stop any hunger drain and refill the bar, so nobody is left winded.
effect clear @a[scores={mgs.mp.in_game=1}] minecraft:hunger
effect give @a[scores={mgs.mp.in_game=1}] minecraft:saturation 5 20 true
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.stam_out 0
scoreboard players set @a[scores={mgs.mp.in_game=1}] mgs.stam_seen 0

# Every shader id off, so nothing survives into the lobby.
execute as @a[scores={mgs.mp.in_game=1}] run function mgs:v5.10.0/player/fx_reset

# The names keep their team's color until reset_player below.
execute if score #mp_played mgs.data matches 1 run function mgs:v5.10.0/multiplayer/announce_stats
execute if score #mp_played mgs.data matches 0 run tellraw @a[scores={mgs.mp.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.match_cancelled","fallback":"Match cancelled.","color":"red"}]

scoreboard objectives setdisplay sidebar.team.red
scoreboard objectives setdisplay sidebar.team.blue
scoreboard objectives setdisplay sidebar.team.gold
scoreboard objectives remove mgs.sidebar
scoreboard objectives setdisplay list

execute if score #mp_hold mgs.data matches 1 run return run schedule function mgs:v5.10.0/multiplayer/release 300t
function mgs:v5.10.0/multiplayer/release

