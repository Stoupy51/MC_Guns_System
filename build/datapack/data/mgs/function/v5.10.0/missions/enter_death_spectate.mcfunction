
#> mgs:v5.10.0/missions/enter_death_spectate
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/simulate_death
#			mgs:v5.10.0/missions/on_respawn
#

tag @s add mgs.temp_victim
execute if entity @s[tag=mgs.temp_killer] run function mgs:v5.10.0/missions/random_self_kill_message
execute unless entity @s[tag=mgs.temp_killer] if entity @e[tag=mgs.temp_killer] run function mgs:v5.10.0/missions/random_kill_message
execute unless entity @e[tag=mgs.temp_killer] run function mgs:v5.10.0/missions/random_death_message
tag @e[tag=mgs.temp_killer] remove mgs.temp_killer
tag @s remove mgs.temp_victim

# A stuck grenade stays where the player died instead of following them to their respawn.
scoreboard players reset @s mgs.stuck_id

# First, while the gun is still held: it can be picked up for 30 s.
execute at @s run function mgs:v5.10.0/multiplayer/drop_held_weapon

# 3 s of spectating before the respawn.
gamemode spectator @s
# A simulated death keeps the effects of a flashbang.
effect clear @s darkness
effect clear @s blindness
scoreboard players set @s mgs.mp.spectate_timer 60

# A simulated death keeps the camera at the death point; a vanilla death already moved the player, so they spectate a teammate.
execute unless score @s mgs.mi.died_here matches 1 run function mgs:v5.10.0/missions/spectate_random_player

title @s times 0 70 10
title @s title ["☠"]
title @s subtitle [{"translate":"mgs.respawning_in_3_seconds","fallback":"Respawning in 3 seconds...","color":"gray"}]
execute at @s run playsound minecraft:entity.player.hurt ambient @s

