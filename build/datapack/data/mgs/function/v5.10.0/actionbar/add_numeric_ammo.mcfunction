
#> mgs:v5.10.0/actionbar/add_numeric_ammo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/actionbar/add_magazine
#

execute store result storage mgs:temp actionbar.count int 1 run scoreboard players get #remaining mgs.data
data modify storage mgs:temp actionbar.list append string storage mgs:temp actionbar.count
data modify storage mgs:temp actionbar.list append value {"text":"x "}
data modify storage mgs:temp actionbar.list append value {"text":"A","font":"mgs:icons","shadow_color":[0,0,0,0],"color":"white"}

