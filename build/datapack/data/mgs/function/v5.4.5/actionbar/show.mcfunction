
#> mgs:v5.4.5/actionbar/show
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.4.5/player/tick
#			mgs:v5.4.5/dialog/close_then
#

# Everything on the bar only changes while the weapon is in use, so idle refreshes every 10 ticks instead of every tick
# (~50 commands and a macro parse); ab_force (fire-mode toggle) forces a refresh the use detection cannot see.
scoreboard players set #ab_active mgs.data 0
execute if score @s mgs.cooldown > #total_tick mgs.data run scoreboard players set #ab_active mgs.data 1
execute if score @s mgs.pending_clicks matches 0.. run scoreboard players set #ab_active mgs.data 1
execute if score @s mgs.previous_dps matches 1.. run scoreboard players set #ab_active mgs.data 1
execute if score @s mgs.ab_force matches 1 run scoreboard players set #ab_active mgs.data 1
scoreboard players operation #ab_phase mgs.data = #total_tick mgs.data
scoreboard players operation #ab_phase mgs.data %= #10 mgs.data
execute if score #ab_active mgs.data matches 0 unless score #ab_phase mgs.data matches 0 run return 0
scoreboard players set @s mgs.ab_force 0

function mgs:v5.4.5/actionbar/build_fire_mode_indicator

function mgs:v5.4.5/actionbar/add_cooldown_indicator

execute store result score #capacity mgs.data run data get storage mgs:gun all.stats.capacity
execute store result score #remaining mgs.data run scoreboard players get @s mgs.remaining_bullets

data modify storage mgs:temp actionbar.list append value " "

# Above 15 bullets, numbers; otherwise icons. Shells loaded one by one already show how far their reload is.
scoreboard players set #ab_reload mgs.data 0
execute if entity @s[tag=mgs.reloading] unless data storage mgs:gun all.stats.single_reload run scoreboard players set #ab_reload mgs.data 1
execute if score #ab_reload mgs.data matches 1 run function mgs:v5.4.5/actionbar/add_reload
execute if score #ab_reload mgs.data matches 0 if score #capacity mgs.data matches 16.. run function mgs:v5.4.5/actionbar/add_numeric_ammo
execute if score #ab_reload mgs.data matches 0 if score #capacity mgs.data matches ..15 run function mgs:v5.4.5/actionbar/add_icon_ammo

data modify storage mgs:temp actionbar.list append value {"text":" | ","color":"#c77e36"}
execute store result score #reserve mgs.data run scoreboard players get @s mgs.reserve_ammo
data modify storage mgs:temp actionbar.list append value {"score":{"name":"#reserve","objective":"mgs.data"}}
data modify storage mgs:temp actionbar.list append value {"text":"x "}
data modify storage mgs:temp actionbar.list append value {"text":"A","font":"mgs:icons","shadow_color":[0,0,0,0],"color":"gray"}

function mgs:v5.4.5/actionbar/add_dps

# One bar holds one message: a bomb carrier reads the reminder after the gun, instead of a second message hiding the gun.
execute if entity @s[tag=mgs.snd_carrier] run data modify storage mgs:temp actionbar.list append value {"translate":"mgs.you_have_the_bomb_plant_at_a_site","fallback":"    💣 You have the bomb: plant at a site","color":"gold"}
execute if entity @s[tag=mgs.demo_atk] run data modify storage mgs:temp actionbar.list append value {"translate":"mgs.you_are_carrying_a_bomb_sneak_at_a_site_to_plant","fallback":"    💣 You are carrying a bomb - sneak at a site to plant","color":"gold"}

function mgs:v5.4.5/actionbar/display with storage mgs:temp actionbar

