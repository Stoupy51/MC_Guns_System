
#> mgs:v5.4.5/zombies/perks/guardians
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/start_round
#

kill @e[type=minecraft:iron_golem,tag=mgs.guardian_golem]
execute as @a[scores={mgs.zb.in_game=1,mgs.zb.ability=2},gamemode=!spectator] at @s run function mgs:v5.4.5/zombies/perks/guardian

