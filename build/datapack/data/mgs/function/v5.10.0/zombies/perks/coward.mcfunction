
#> mgs:v5.10.0/zombies/perks/coward
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/ability_tick [ at @s ]
#

# Half of 20 HP, or of Juggernog's 40.
execute if score @s mgs.health matches 11.. unless score @s mgs.zb.perk.juggernog matches 1 run return 0

function mgs:v5.10.0/zombies/respawn_tp
scoreboard players set @s mgs.zb.ability_cd 1
effect give @s speed 5 1 true
effect give @s regeneration 5 1 true
data modify storage smithed.actionbar:input message set value {json:["🏃 ",{"translate":"mgs.coward_you_escaped_to_a_spawn","fallback":"Coward! You escaped to a spawn","color":"yellow"}],priority:"notification",freeze:50}
function #smithed.actionbar:message

