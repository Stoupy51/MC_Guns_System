
#> mgs:v5.10.0/zombies/perks/guardian
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/guardians [ at @s ]
#

# Player-made, or a stray bullet would turn it against its owner.
summon minecraft:iron_golem ~ ~ ~ {Tags:["mgs.guardian_golem","mgs.zombies_entity"],PlayerCreated:1b,DeathLootTable:"minecraft:empty",CustomName:{"translate":"mgs.guardian","fallback":"Guardian","color":"green"}}
data modify storage smithed.actionbar:input message set value {json:["🛡 ",{"translate":"mgs.your_guardian_is_here","fallback":"Your guardian is here","color":"green"}],priority:"notification",freeze:50}
function #smithed.actionbar:message

