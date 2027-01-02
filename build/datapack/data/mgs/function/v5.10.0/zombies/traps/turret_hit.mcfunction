
#> mgs:v5.10.0/zombies/traps/turret_hit
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/zombies/traps/turret_shoot
#

execute at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..128]

# 45% of the zombie's whole health.
execute if entity @s[tag=mgs.zombie_round] store result storage mgs:temp _trap_dmg.amount int 0.45 run scoreboard players get @s mgs.zb.max_hp
execute if entity @s[tag=mgs.zombie_round] run data modify storage mgs:temp _trap_dmg.type set value "mgs:bullet"
execute if entity @s[tag=mgs.zombie_round] run return run function mgs:v5.10.0/zombies/traps/apply_trap_damage with storage mgs:temp _trap_dmg

execute if entity @s[type=player,gamemode=!creative,gamemode=!spectator] if score @s mgs.zb.in_game matches 1 run function mgs:v5.10.0/zombies/hurt_player/take {amount:2,source:"mgs:bullet"}

