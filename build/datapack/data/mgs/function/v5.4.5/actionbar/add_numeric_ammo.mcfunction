
#> mgs:v5.4.5/actionbar/add_numeric_ammo
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/actionbar/show
#

data modify storage mgs:temp actionbar.list append value {"score":{"name":"#remaining","objective":"mgs.data"}}
data modify storage mgs:temp actionbar.list append value {"text":"x "}
data modify storage mgs:temp actionbar.list append value {"text":"A","font":"mgs:icons","shadow_color":[0,0,0,0],"color":"white"}

