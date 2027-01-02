
#> mgs:v5.10.0/zombies/perks/guardians
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/start_round
#

kill @e[type=minecraft:iron_golem,tag=mgs.guardian_golem]
execute as @a[scores={mgs.zb.in_game=1,mgs.zb.ability=2},gamemode=!spectator] at @s run function mgs:v5.10.0/zombies/perks/guardian

