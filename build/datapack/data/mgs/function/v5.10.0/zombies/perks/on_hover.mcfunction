
#> mgs:v5.10.0/zombies/perks/on_hover
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/setup_iter {run:"function mgs:v5.10.0/zombies/perks/on_hover",executor:"source"} [ as @n[tag=mgs.pk_new] ]
#

execute store result storage mgs:temp _pk_hover.id int 1 run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.perk.id
function mgs:v5.10.0/zombies/perks/lookup_perk with storage mgs:temp _pk_hover
function mgs:v5.10.0/zombies/perks/get_hover_name
function mgs:v5.10.0/zombies/perks/check_power
execute if score #pk_off mgs.data matches 1 run return run function mgs:v5.10.0/zombies/perks/show_no_power

function mgs:v5.10.0/zombies/perks/read_price with storage mgs:temp _pk_data
execute if score #pk_partial mgs.data matches 1.. run return run function mgs:v5.10.0/zombies/perks/show_chip_in
function mgs:v5.10.0/zombies/perks/show_price

