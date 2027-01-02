
#> mgs:v5.10.0/zombies/traps/cooldown_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/game_tick [ as @e[type=minecraft:marker,tag=mgs.trap_center,scores={mgs.zb.trap.cd=1..}] ]
#

# A loaded save can hold a deadline here instead of a duration: cleared.
execute if score @s mgs.zb.trap.cd > @s mgs.zb.trap.cd_max run scoreboard players set @s mgs.zb.trap.cd 0

scoreboard players operation @s mgs.zb.trap.cd -= #tick_delta mgs.data

