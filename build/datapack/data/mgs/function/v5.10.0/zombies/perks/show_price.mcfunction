
#> mgs:v5.10.0/zombies/perks/show_price
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/on_hover
#

data modify storage smithed.actionbar:input message set value {json:[["","🥤 ",{"storage":"mgs:temp","nbt":"_pk_hover_name","color":"light_purple","interpret":true}],"   ",{"score":{"name":"#pk_price","objective":"mgs.data"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}]],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #pk_price mgs.data run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

