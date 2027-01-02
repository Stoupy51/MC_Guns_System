
#> mgs:v5.10.0/utils/signal_and_damage
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/raycast/apply_damage
#			mgs:v5.10.0/projectile/explode [ as @n[tag=...] ]
#			mgs:v5.10.0/projectile/damage_entity
#

data modify storage mgs:temp _hit set value {source:"mgs:bullet by @n[tag=mgs.ticking]",scaled:true}
# Missions needs the state check: mi.in_game is an opt-in flag already set in the lobby.
# The damage before armor, on purpose: the guns are tuned for a last hit that armor does not stop.
execute store result score #incoming_dmg mgs.data run data get storage mgs:input with.amount 10
execute store result score #victim_hp mgs.data run data get entity @s Health 10
# Nobody is hurt once a multiplayer match is decided, while its players cool down before the replay.
execute if score #mp_end_tick mgs.data matches 1.. if entity @s[type=player,scores={mgs.mp.in_game=1}] run return fail
execute if entity @s[type=player,scores={mgs.mp.in_game=1}] if score #incoming_dmg mgs.data >= #victim_hp mgs.data run return run function mgs:v5.10.0/multiplayer/simulate_death
execute if data storage mgs:missions game{state:"active"} if entity @s[type=player,scores={mgs.mi.in_game=1}] if score #incoming_dmg mgs.data >= #victim_hp mgs.data run return run function mgs:v5.10.0/missions/simulate_death

# Zombies holds the last hit of its traps and of its enemies' blows back the same way (see zombies/player/hurt).
data modify storage mgs:temp _hit.amount set from storage mgs:input with.amount
execute if entity @s[type=player,scores={mgs.zb.in_game=1}] if data storage mgs:zombies game{state:"active"} if function mgs:v5.10.0/zombies/hurt_player/goes_down run return 1

# Otherwise normal damage and signals.
function mgs:v5.10.0/utils/damage with storage mgs:input with
function #mgs:signals/damage with storage mgs:input with

