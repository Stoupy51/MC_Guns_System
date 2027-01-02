
#> mgs:v5.10.0/switch/on_weapon_switch
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/switch/main
#

# Deferred reload: no ammo was consumed yet.
execute if entity @s[tag=mgs.reloading] run tag @s remove mgs.reloading
execute if entity @s[tag=mgs.pump_sound] run tag @s remove mgs.pump_sound

# Zoomed on the previous weapon: clear the zoom score and slowness, or it stays stuck.
execute if score @s mgs.zoom matches 1 run function mgs:v5.10.0/zoom/clear_state

scoreboard players set @s mgs.burst_count 0

execute store result score #cooldown mgs.data run data get storage mgs:gun all.stats.switch

# quick_swap is a percentage (20 = 20% faster).
execute if score @s mgs.special.quick_swap matches 1.. run function mgs:v5.10.0/switch/apply_quick_swap

# As an expiry tick.
scoreboard players operation #cooldown mgs.data += #total_tick mgs.data
scoreboard players operation @s mgs.cooldown = #cooldown mgs.data
scoreboard players operation @s mgs.zoom_ready = #cooldown mgs.data

function mgs:v5.10.0/switch/force_switch_animation

function mgs:v5.10.0/ammo/compute_reserve

# The last gun would stay on the action bar for 3 s.
execute unless data storage mgs:gun all.gun run title @s actionbar ""

# Run as the player; weapon data in mgs:signals.
data modify storage mgs:signals on_switch set value {}
data modify storage mgs:signals on_switch.weapon set from storage mgs:gun all
function #mgs:signals/on_switch

# Unequipping: the previous weapon (remaining bullets -1) gets the player's ammo count back into its stats.
execute if score @s mgs.last_selected matches 1.. run function mgs:v5.10.0/ammo/update_old_weapon

# Equipping: its ammo count goes to the player's score, and the item is marked -1 (live in the score).
execute if score #current_id mgs.data matches 1.. run function mgs:v5.10.0/ammo/copy_data

# The next gun may be a dual wield too, with another twin.
execute if items entity @s weapon.offhand *[custom_data~{mgs:{twin:true}}] run item replace entity @s weapon.offhand with minecraft:air
scoreboard players operation @s mgs.left_cooldown = @s mgs.cooldown
scoreboard players set @s mgs.left_pending -1
scoreboard players set @s mgs.left_burst 0

