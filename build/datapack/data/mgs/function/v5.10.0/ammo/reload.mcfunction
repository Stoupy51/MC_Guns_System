
#> mgs:v5.10.0/ammo/reload
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/right_click
#			mgs:v5.10.0/player/swap_and_reload
#			mgs:v5.10.0/weapon/left_click
#			mgs:v5.10.0/ammo/decrease
#			mgs:v5.10.0/ammo/single_reload_continue
#			mgs:v5.10.0/dual_wield/left_trigger
#

execute if score #shot_hand mgs.data matches 2 run return run scoreboard players set #left_reload mgs.data 1


execute if entity @s[tag=mgs.reloading] run return fail
function mgs:v5.10.0/ammo/check_reload
execute if score #can_reload mgs.data matches 0 run return fail

scoreboard players set @s mgs.cooldown 5
scoreboard players operation @s mgs.cooldown += #total_tick mgs.data
execute if score #can_reload mgs.data matches 1 run return run playsound mgs:common/empty ambient @s

# Reload duration, the longest of a dual wield, with the quick_reload reduction.
execute store result score @s mgs.cooldown run data get storage mgs:gun all.stats.reload_time
execute store result score #twin_reload mgs.data run data get storage mgs:gun all.stats.dual_wield.stats.reload_time
scoreboard players operation @s mgs.cooldown > #twin_reload mgs.data

# quick_reload is a percentage (20 = 20% faster).
execute if score @s mgs.special.quick_reload matches 1.. run function mgs:v5.10.0/ammo/apply_quick_reload

scoreboard players operation @s mgs.reload_ticks = @s mgs.cooldown

# As an expiry tick.
scoreboard players operation @s mgs.cooldown += #total_tick mgs.data

function mgs:v5.10.0/switch/force_switch_animation

# Each sound is guarded: not every weapon defines all of them, and a missing macro argument errors.
execute if data storage mgs:gun all.sounds.reload run function mgs:v5.10.0/sound/reload_start with storage mgs:gun all.sounds
execute if data storage mgs:gun all.sounds.playerbegin run function mgs:v5.10.0/sound/player_begin with storage mgs:gun all.sounds

tag @s add mgs.reloading

# Run as the player; weapon data in mgs:signals.
data modify storage mgs:signals on_reload set value {}
data modify storage mgs:signals on_reload.weapon set from storage mgs:gun all
function #mgs:signals/on_reload

