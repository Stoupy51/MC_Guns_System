
#> mgs:v5.10.0/zombies/mystery_box/hover_at_box
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/on_hover [ at @n[tag=bs.interaction.target] ]
#

scoreboard players operation @s mgs.mb.hover = #total_tick mgs.data
scoreboard players add @s mgs.mb.hover 1

execute if entity @n[tag=mgs.mb_display,distance=..3,scores={mgs.mb.anim=1..}] run return run function mgs:v5.10.0/zombies/mystery_box/hud_spinning
# Ready: name the waiting weapon, else a generic prompt.
data remove storage mgs:temp _mb_hover_name
execute if entity @n[tag=mgs.mb_display,distance=..3] run data modify storage mgs:temp _mb_hover_name set from entity @n[tag=mgs.mb_display,distance=..3] item.components."minecraft:item_name"
data modify storage mgs:temp _mb_hover set value {base_weapon:""}
data modify storage mgs:temp _mb_hover.base_weapon set from entity @n[tag=mgs.mb_display,distance=..3] item.components."minecraft:custom_data".mgs.stats.base_weapon
execute if entity @n[tag=mgs.mb_display,distance=..3] if data storage mgs:temp _mb_hover_name run return run function mgs:v5.10.0/zombies/mystery_box/hud_ready_named with storage mgs:temp _mb_hover
execute if entity @n[tag=mgs.mb_display,distance=..3] run return run function mgs:v5.10.0/zombies/mystery_box/hud_ready
function mgs:v5.10.0/zombies/mystery_box/hud_price

