
#> mgs:v5.10.0/zombies/doors/on_hover
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/doors/setup_iter {run:"function mgs:v5.10.0/zombies/doors/on_hover",executor:"source"} [ as @e[tag=mgs.door_new] ]
#

function mgs:v5.10.0/zombies/doors/read_price
execute store result score #door_link mgs.data run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.door.link
execute store result storage mgs:temp _door_hover.id int 1 run scoreboard players get #door_link mgs.data
execute if entity @e[tag=bs.interaction.target,tag=mgs.door_back] run function mgs:v5.10.0/zombies/doors/get_hover_name_back with storage mgs:temp _door_hover
execute unless entity @e[tag=bs.interaction.target,tag=mgs.door_back] run function mgs:v5.10.0/zombies/doors/get_hover_name with storage mgs:temp _door_hover
execute store result score #door_min_round mgs.data run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.door.minr
execute if score #door_min_round mgs.data > #zb_round mgs.data run return run function mgs:v5.10.0/zombies/doors/show_locked
execute if score #door_partial mgs.data matches 1.. run return run function mgs:v5.10.0/zombies/doors/show_chip_in
function mgs:v5.10.0/zombies/doors/show_price

