
#> mgs:v5.10.0/zombies/mystery_box/sync_interaction_one
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/sync_interaction_visibility [ as @e[tag=mgs.mystery_box_pos] & at @s ]
#

# Run as a box interaction entity, at it.
scoreboard players set #mb_vis mgs.data 0
execute if entity @s[tag=mgs.mystery_box_active] run scoreboard players set #mb_vis mgs.data 1
execute if score #zb_fire_sale_timer mgs.data matches 1.. if entity @s[tag=mgs.mb_fs_active] run scoreboard players set #mb_vis mgs.data 1
execute if entity @n[tag=mgs.mb_display,distance=..3] run scoreboard players set #mb_vis mgs.data 1

# The hitboxes go first, found around it.
execute if score #mb_vis mgs.data matches 1 if entity @s[tag=mgs.roam_hidden] as @e[type=minecraft:interaction,tag=mgs.hitbox,distance=..0.6] at @s run tp @s ~ ~512 ~
execute if score #mb_vis mgs.data matches 0 unless entity @s[tag=mgs.roam_hidden] as @e[type=minecraft:interaction,tag=mgs.hitbox,distance=..0.6] at @s run tp @s ~ ~-512 ~
execute if score #mb_vis mgs.data matches 1 if entity @s[tag=mgs.roam_hidden] run function mgs:v5.10.0/zombies/roaming/interaction_show
execute if score #mb_vis mgs.data matches 0 unless entity @s[tag=mgs.roam_hidden] run function mgs:v5.10.0/zombies/roaming/interaction_hide

