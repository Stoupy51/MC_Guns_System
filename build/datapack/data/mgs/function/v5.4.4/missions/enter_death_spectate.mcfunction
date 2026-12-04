
#> mgs:v5.4.4/missions/enter_death_spectate
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/missions/simulate_death
#			mgs:v5.4.4/missions/on_respawn
#

tellraw @a[scores={mgs.mi.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"red"}],[{"text":" ","color":"gray"}, {"translate":"mgs.died","fallback":"died."}]]

# A stuck grenade stays where the player died instead of following them to their respawn.
scoreboard players reset @s mgs.stuck_id

# First, while the gun is still held: it can be picked up for 30 s.
execute at @s run function mgs:v5.4.4/multiplayer/drop_held_weapon

# 3 s of spectating before the respawn.
gamemode spectator @s
scoreboard players set @s mgs.mp.spectate_timer 60

# A simulated death keeps the camera at the death point; a vanilla death already moved the player, so they spectate a teammate.
execute unless score @s mgs.mi.died_here matches 1 run function mgs:v5.4.4/missions/spectate_random_player

title @s times 0 70 10
title @s title ["☠"]
title @s subtitle [{"translate":"mgs.respawning_in_3_seconds","fallback":"Respawning in 3 seconds...","color":"gray"}]
execute at @s run playsound minecraft:entity.player.hurt ambient @s

