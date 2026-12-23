
#> mgs:v5.4.5/missions/stop
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/missions/end_prep
#			mgs:v5.4.5/missions/victory 300t [ scheduled ]
#			mgs:v5.4.5/lobby/missions/leave
#			mgs:v5.4.5/lobby/missions/second
#

execute unless score #in_missions_map mgs.data matches 1 run return run function mgs:v5.4.5/shared/enter_map {mode:"missions",fn:"mgs:v5.4.5/missions/stop"}

execute if data storage mgs:missions game{state:"lobby"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_game_to_stop","fallback":"No game to stop!","color":"red"}]
execute unless data storage mgs:missions game{state:"ended"} run tellraw @a[scores={mgs.mi.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.mission_ended","fallback":"Mission ended.","color":"red"}]
data modify storage mgs:missions game.state set value "lobby"
schedule clear mgs:v5.4.5/missions/end_prep
schedule clear mgs:v5.4.5/missions/stop

kill @e[tag=mgs.mission_enemy]
kill @e[tag=mgs.missions_entity]

execute if score #mi_has_boundary mgs.data matches 1 run function mgs:v5.4.5/shared/remove_forceload
execute if data storage mgs:missions game.kept_chunks[0] run function mgs:v5.4.5/missions/release_chunks

function #mgs:missions/on_mission_end

scoreboard players set #any_game_active mgs.data 0
execute if data storage mgs:multiplayer game.state unless data storage mgs:multiplayer game{state:"lobby"} run scoreboard players set #any_game_active mgs.data 1
execute if data storage mgs:missions game.state unless data storage mgs:missions game{state:"lobby"} run scoreboard players set #any_game_active mgs.data 1
execute if data storage mgs:zombies game.state unless data storage mgs:zombies game{state:"lobby"} run scoreboard players set #any_game_active mgs.data 1
execute if score #any_game_active mgs.data matches 0 run gamerule natural_health_regeneration true

# Stop any hunger drain and refill the bar, so nobody is left winded.
effect clear @a[scores={mgs.mi.in_game=1}] minecraft:hunger
effect give @a[scores={mgs.mi.in_game=1}] minecraft:saturation 5 20 true
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.stam_out 0
scoreboard players set @a[scores={mgs.mi.in_game=1}] mgs.stam_seen 0

# Every shader id off, so nothing survives into the lobby.
execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.4.5/player/fx_reset

execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.4.5/missions/reset_player
scoreboard players set @a mgs.mi.in_game 0
scoreboard players set #mi_timer mgs.data 0
scoreboard players set #mi_total_enemies mgs.data 0
scoreboard players set #mi_has_boundary mgs.data 0
scoreboard players set @a mgs.mi.kills 0
scoreboard players set @a mgs.mi.deaths 0

