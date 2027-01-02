
#> mgs:v5.10.0/zombies/hurt_player/on_simulated_hit
#
# @executed	as the player & at current position
#
# @within	advancement mgs:v5.10.0/zombies/simulated_hit
#			mgs:v5.10.0/dialog/close_then
#

advancement revoke @s only mgs:v5.10.0/zombies/simulated_hit
execute unless data storage mgs:zombies game{state:"active"} run return fail

execute on attacker run tag @s add mgs.zb_striker
data modify storage mgs:temp _hit set value {amount:0f,source:"minecraft:mob_attack by @n[tag=mgs.zb_striker]",scaled:true,landed:true}
execute on attacker store result storage mgs:temp _hit.amount float 0.001 run attribute @s minecraft:attack_damage get 1000
execute unless function mgs:v5.10.0/zombies/hurt_player/goes_down run function mgs:v5.10.0/zombies/hurt_player/deal with storage mgs:temp _hit
tag @n[tag=mgs.zb_striker] remove mgs.zb_striker

