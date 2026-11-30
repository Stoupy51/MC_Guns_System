
#> mgs:v5.4.4/utils/signal_and_damage
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/raycast/apply_damage
#			mgs:v5.4.4/projectile/explode [ as @n[tag=...] ]
#			mgs:v5.4.4/projectile/damage_entity
#

# Missions needs the state check: mi.in_game is an opt-in flag already set in the lobby.
execute store result score #incoming_dmg mgs.data run data get storage mgs:input with.amount 10
execute store result score #victim_hp mgs.data run data get entity @s Health 10
# Nobody is hurt once a multiplayer match is decided, while its players cool down before the replay.
execute if score #mp_end_tick mgs.data matches 1.. if entity @s[type=player,scores={mgs.mp.in_game=1..}] run return fail
execute if entity @s[type=player,scores={mgs.mp.in_game=1..}] if score #incoming_dmg mgs.data >= #victim_hp mgs.data run return run function mgs:v5.4.4/multiplayer/simulate_death
execute if data storage mgs:missions game{state:"active"} if entity @s[type=player,scores={mgs.mi.in_game=1..}] if score #incoming_dmg mgs.data >= #victim_hp mgs.data run return run function mgs:v5.4.4/missions/simulate_death

# Otherwise normal damage and signals.
function mgs:v5.4.4/utils/damage with storage mgs:input with
function #mgs:signals/damage with storage mgs:input with

