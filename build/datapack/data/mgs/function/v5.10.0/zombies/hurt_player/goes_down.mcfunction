
#> mgs:v5.10.0/zombies/hurt_player/goes_down
#
# @within	string in mgs:v5.10.0/utils/signal_and_damage
#			string in mgs:v5.10.0/utils/signal_and_damage_plain
#			mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/hurt_player/on_simulated_hit with storage mgs:temp _hit
#			mgs:v5.10.0/zombies/hurt_player/take with storage mgs:temp _hit
#

# Resistance V, as during a Dying Wish: whatever hits them, they lose nothing.
execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:{min:4}}}}} run return fail

# The damage before armor, as in the other modes.
execute store result score #zb_hit mgs.data run data get storage mgs:temp _hit.amount 1000
execute if data storage mgs:temp _hit.scaled run function mgs:v5.10.0/zombies/hurt_player/scale
execute store result score #zb_health mgs.data run data get entity @s Health 1000
execute if score #zb_hit mgs.data < #zb_health mgs.data run return fail

# The game refuses a teammate's bullet, or a second hit within half a second. A touch it lets through plays the hurt sound.
data modify storage mgs:temp _hit.amount set value 0.000100f
execute unless data storage mgs:temp _hit.landed store success score #zb_hit mgs.data run function mgs:v5.10.0/zombies/hurt_player/deal with storage mgs:temp _hit
execute if score #zb_hit mgs.data matches 0 run return fail

execute unless score @s mgs.zb.vox_attack > #total_tick mgs.data run function mgs:v5.10.0/zombies/vocals/attack
execute if score @s mgs.special.widows_wine matches 1 run function mgs:v5.10.0/zombies/perks/widows_on_hurt
execute at @s run function mgs:v5.10.0/zombies/revive/on_down
return 1

