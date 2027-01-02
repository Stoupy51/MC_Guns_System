
#> mgs:v5.10.0/mob/tick
#
# @executed	as @e[tag=mgs.armed] & at @s
#
# @within	mgs:v5.10.0/tick [ as @e[tag=mgs.armed] & at @s ]
#			mgs:v5.10.0/dialog/close_then
#

execute unless entity @s[tag=mgs.mob_init] run function mgs:v5.10.0/mob/init

execute if score @s mgs.mob.timer matches 1.. run scoreboard players remove @s mgs.mob.timer 1

execute if score @s mgs.mob.timer matches 0 if entity @s[tag=mgs.mob_sleeping] run function mgs:v5.10.0/mob/wake_up
execute if score @s mgs.mob.timer matches 0 unless entity @s[tag=mgs.mob_sleeping] unless score @s mgs.mob.sleep_time matches 0 run function mgs:v5.10.0/mob/go_sleep

# Nobody sleeps under the fire of a player. The game remembers an attacker for 5 s, and a dead player is a spectator.
scoreboard players set #mob_attacked mgs.data 0
execute store success score #mob_attacked mgs.data on attacker if entity @s[type=player,gamemode=!spectator,gamemode=!creative]
execute if score #mob_attacked mgs.data matches 1 if entity @s[tag=mgs.mob_sleeping] run function mgs:v5.10.0/mob/wake_up

execute if score @s mgs.cooldown matches 1.. run scoreboard players remove @s mgs.cooldown 1

execute if entity @s[tag=mgs.mob_sleeping] run return 0
execute if score @s mgs.cooldown matches 1.. run return 0

# Its attacker, a mob included, else the nearest player.
scoreboard players set #mob_has_target mgs.data 0
execute on attacker unless entity @s[gamemode=!survival,gamemode=!adventure] run function mgs:v5.10.0/mob/become_target
execute if score #mob_has_target mgs.data matches 0 as @p[distance=..64,gamemode=!spectator,gamemode=!creative] run function mgs:v5.10.0/mob/become_target
execute if score #mob_has_target mgs.data matches 0 run return run tag @s remove mgs.mob_engaged

# The damage and raycast system expects the tag.
tag @s add mgs.ticking
function mgs:v5.10.0/mob/attack
tag @s remove mgs.ticking

# limit=1 stops the scan at the only entity that carries the tag.
tag @e[tag=mgs.target,limit=1] remove mgs.target

