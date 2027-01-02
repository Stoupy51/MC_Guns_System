
#> mgs:v5.10.0/actionbar/add_reserve
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/actionbar/show
#			mgs:v5.10.0/actionbar/add_left_magazine
#

data modify storage mgs:temp actionbar.list append value {"text":" | ","color":"#c77e36"}
execute store result storage mgs:temp actionbar.count int 1 run scoreboard players get @s mgs.reserve_ammo
data modify storage mgs:temp actionbar.list append string storage mgs:temp actionbar.count
data modify storage mgs:temp actionbar.list append value {"text":"x "}
data modify storage mgs:temp actionbar.list append value {"text":"A","font":"mgs:icons","shadow_color":[0,0,0,0],"color":"gray"}

