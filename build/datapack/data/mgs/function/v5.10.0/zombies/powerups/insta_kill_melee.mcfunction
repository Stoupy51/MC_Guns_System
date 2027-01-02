
#> mgs:v5.10.0/zombies/powerups/insta_kill_melee
#
# @executed	as the player & at current position
#
# @within	advancement mgs:v5.10.0/insta_kill_melee
#			mgs:v5.10.0/dialog/close_then
#

# HurtTime 10: hurt this very tick.
tag @s add mgs.ik_melee
execute as @e[tag=mgs.zombie_round,tag=!mgs.no_instant_kill,distance=..8,nbt={HurtTime:10s}] run damage @s 100000 minecraft:player_attack by @p[tag=mgs.ik_melee]
tag @s remove mgs.ik_melee

# Last, or the deadly blow would call this again.
advancement revoke @s only mgs:v5.10.0/insta_kill_melee

