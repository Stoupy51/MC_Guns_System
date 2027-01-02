
#> mgs:v5.10.0/multiplayer/vanilla_kill_credit
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/on_respawn
#

# Melee, fall and fire never go through the raycast, so no headshot; cleared so a previous bullet kill cannot leak into it.
scoreboard players set #mp_kill_headshot mgs.data 0
data modify storage mgs:temp kill_icon set value ""
execute if items entity @a[tag=mgs.temp_killer] weapon.mainhand *[custom_data~{mgs:{knife:true}}] run function mgs:v5.10.0/shared/set_kill_icon {base_weapon:"combat_knife"}

# The game already added this kill to the playerKillCount objectives, unlike that of a bullet.
scoreboard players set #mp_kill_vanilla mgs.data 1
execute as @a[tag=mgs.temp_killer] run function #mgs:signals/on_kill
scoreboard players set #mp_kill_vanilla mgs.data 0

function mgs:v5.10.0/multiplayer/random_kill_message

