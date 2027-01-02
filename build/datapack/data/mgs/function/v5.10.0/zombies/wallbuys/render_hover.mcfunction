
#> mgs:v5.10.0/zombies/wallbuys/render_hover
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/on_hover
#			mgs:v5.10.0/zombies/wallbuys/hover_knife
#			mgs:v5.10.0/zombies/wallbuys/hover_lethal
#			mgs:v5.10.0/zombies/wallbuys/hover_tactical
#			mgs:v5.10.0/zombies/wallbuys/hover_refill
#

data modify storage smithed.actionbar:input message set value {json:[["",{"storage":"mgs:temp","nbt":"_wb_picture","interpret":true},"  ",{"storage":"mgs:temp","nbt":"_wb_display_name","color":"yellow","interpret":true}],"   ",{"score":{"name":"#wb_price","objective":"mgs.data"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}],{"storage":"mgs:temp","nbt":"_wb_price_suffix","color":"gray","interpret":true}],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #wb_price mgs.data run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

