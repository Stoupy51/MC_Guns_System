
#> mgs:v5.10.0/actionbar/add_magazine
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/actionbar/show
#			mgs:v5.10.0/actionbar/add_left_magazine
#

execute store result score #capacity mgs.data run data get storage mgs:gun all.stats.capacity
scoreboard players operation #remaining mgs.data = @s mgs.remaining_bullets
execute if score #capacity mgs.data matches 16.. run return run function mgs:v5.10.0/actionbar/add_numeric_ammo
function mgs:v5.10.0/actionbar/add_icon_ammo

