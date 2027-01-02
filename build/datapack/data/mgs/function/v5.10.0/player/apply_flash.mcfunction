
#> mgs:v5.10.0/player/apply_flash
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/fire_weapon
#

# At most one burst per 2 ticks
execute if score @s mgs.last_muzzle_flash > #total_tick mgs.data run return 0
scoreboard players set @s mgs.last_muzzle_flash 2
scoreboard players operation @s mgs.last_muzzle_flash += #total_tick mgs.data

# The cooldown above also paces what other players see: a gun firing every tick would stack the particles into a wall.
execute unless score #shot_hand mgs.data matches 2 at @s anchored eyes run particle flash{color:[1.0, 0.8, 0.5, 1.0]} ^-0.35 ^-0.3 ^1 0 0 0 0 1 force @a[distance=0.01..48]
execute if score #shot_hand mgs.data matches 2 at @s anchored eyes run particle flash{color:[1.0, 0.8, 0.5, 1.0]} ^0.35 ^-0.3 ^1 0 0 0 0 1 force @a[distance=0.01..48]

# Swap the previous burst for the other slot, so the new one is always a fresh chain.
# The sprite sits at the muzzle, which moves on ADS, so the variant follows the shooter's aim.
function mgs:v5.10.0/player/flash_clear
execute store success score #flash_slot_was_1 mgs.data if score @s mgs.flash_slot matches 1
execute store result score @s mgs.flash_slot if score #flash_slot_was_1 mgs.data matches 0

execute unless score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 0 run posteffect add @s mgs:flash_0
execute unless score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 0 run scoreboard players set @s mgs.flash_id 1

execute unless score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 1 run posteffect add @s mgs:flash_1
execute unless score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 1 run scoreboard players set @s mgs.flash_id 2

execute if score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 0 run posteffect add @s mgs:flash_zoom_0
execute if score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 0 run scoreboard players set @s mgs.flash_id 3

execute if score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 1 run posteffect add @s mgs:flash_zoom_1
execute if score @s mgs.zoom matches 1 unless score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 1 run scoreboard players set @s mgs.flash_id 4

execute unless score @s mgs.zoom matches 1 if score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 0 run posteffect add @s mgs:flash_left_0
execute unless score @s mgs.zoom matches 1 if score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 0 run scoreboard players set @s mgs.flash_id 5

execute unless score @s mgs.zoom matches 1 if score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 1 run posteffect add @s mgs:flash_left_1
execute unless score @s mgs.zoom matches 1 if score #shot_hand mgs.data matches 2 if score @s mgs.flash_slot matches 1 run scoreboard players set @s mgs.flash_id 6

# The flash lights from unmagnified depth, so the zoom must run after it; the crosshair stays on top
function mgs:v5.10.0/zoom/fx_to_back
function mgs:v5.10.0/zoom/crosshair_to_back
scoreboard players set @s mgs.flash_off 2
scoreboard players operation @s mgs.flash_off += #total_tick mgs.data

