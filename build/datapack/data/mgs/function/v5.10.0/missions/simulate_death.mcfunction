
#> mgs:v5.10.0/missions/simulate_death
#
# @within	mgs:v5.10.0/utils/signal_and_damage
#			mgs:v5.10.0/utils/signal_and_damage_plain
#			mgs:v5.10.0/dialog/close_then
#

# A second bullet in the same tick, or an OOB kill on top of one.
execute if score @s mgs.mp.spectate_timer matches 1.. run return 0
execute if entity @s[gamemode=spectator] run return 0

# Healed so the player never really dies.
effect give @s instant_health 1 10 true
scoreboard players add @s mgs.mi.deaths 1
scoreboard players add @s mgs.st.mi.deaths 1

# `mgs:input with` is shared scratch that the damage signal reuses.
data modify storage mgs:temp _mi_death set from storage mgs:input with
scoreboard players set #mp_kill_headshot mgs.data 0
execute store result score #mp_kill_headshot mgs.data run data get storage mgs:temp _mi_death.headshot

# Hit effects, hitmarker and DPS, for hits.
execute if data storage mgs:temp _mi_death.amount run function #mgs:signals/damage with storage mgs:temp _mi_death

data modify storage mgs:temp kill_icon set value ""
execute if data storage mgs:temp _mi_death.weapon.stats.base_weapon run function mgs:v5.10.0/shared/set_kill_icon with storage mgs:temp _mi_death.weapon.stats
execute if data storage mgs:temp _mi_death.attacker run function mgs:v5.10.0/missions/tag_attacker with storage mgs:temp _mi_death

# No vanilla death: the body is still where it fell, so the camera stays there instead of snapping to a teammate.
scoreboard players set @s mgs.mi.died_here 1

function mgs:v5.10.0/missions/enter_death_spectate

