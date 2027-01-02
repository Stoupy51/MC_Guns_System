
#> mgs:v5.10.0/multiplayer/enter_death_spectate
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/simulate_death
#			mgs:v5.10.0/multiplayer/on_respawn
#

function mgs:v5.10.0/multiplayer/kill_cam/on_death

# A stuck grenade stays where the player died instead of following them to their respawn.
scoreboard players reset @s mgs.stuck_id

# First, while the gun is still held: it can be picked up for 30 s.
execute at @s run function mgs:v5.10.0/multiplayer/drop_held_weapon

# 3 s of watching their killer. S&D has no respawn, and its dead watch their own team instead: they would give the killer's position away.
gamemode spectator @s
# A simulated death keeps the effects of a flashbang.
effect clear @s darkness
effect clear @s blindness
scoreboard players set @s mgs.mp.spectate_timer 60
execute if data storage mgs:multiplayer game{gamemode:"snd"} run function mgs:v5.10.0/multiplayer/gamemodes/snd/on_death
execute unless data storage mgs:multiplayer game{gamemode:"snd"} run spectate @p[tag=mgs.temp_killer,gamemode=!spectator] @s
execute unless data storage mgs:multiplayer game{gamemode:"snd"} unless entity @a[tag=mgs.temp_killer] run function mgs:v5.10.0/multiplayer/spectate_random_player
tag @a[tag=mgs.temp_killer] remove mgs.temp_killer

# The deciding kill's victim keeps the result of the match on screen.
execute if score #mp_end_tick mgs.data matches 1.. run return 0

title @s times 0 70 10
title @s title ["☠"]
title @s subtitle [{"translate":"mgs.respawning_in_3_seconds","fallback":"Respawning in 3 seconds...","color":"gray"}]
execute if data storage mgs:multiplayer game{gamemode:"snd"} run title @s subtitle [{"translate":"mgs.respawning_next_round","fallback":"Respawning next round","color":"gray"}]
execute at @s run playsound minecraft:entity.player.hurt ambient @s

