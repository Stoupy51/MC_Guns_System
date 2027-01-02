
#> mgs:v5.10.0/zombies/ability_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/game_tick
#

execute as @a[scores={mgs.zb.in_game=1,mgs.zb.ability=1,mgs.zb.ability_cd=0,mgs.health=1..20},gamemode=!spectator] at @s run function mgs:v5.10.0/zombies/perks/coward

