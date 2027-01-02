
#> mgs:v5.10.0/multiplayer/simulate_death_fire_kill
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/simulate_death with storage mgs:temp _mp_death
#
# @args		attacker (unknown)
#

$tag $(attacker) add mgs.temp_killer

# The victim tagged as killer: self-damage.
execute if entity @s[tag=mgs.temp_killer] run tag @s remove mgs.temp_killer
execute unless entity @a[tag=mgs.temp_killer] run return run function mgs:v5.10.0/multiplayer/random_self_kill_message

tag @s add mgs.temp_victim
$execute as $(attacker) run function #mgs:signals/on_kill
function mgs:v5.10.0/multiplayer/random_kill_message
tag @s remove mgs.temp_victim

