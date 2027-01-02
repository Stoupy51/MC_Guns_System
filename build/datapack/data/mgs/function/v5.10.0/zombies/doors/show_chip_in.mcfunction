
#> mgs:v5.10.0/zombies/doors/show_chip_in
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/doors/on_hover
#

data modify storage smithed.actionbar:input message set value {json:[["","🛠 ",{"storage":"mgs:temp","nbt":"_door_hover_name","color":"yellow","interpret":true}],"   ",{"score":{"name":"#door_price","objective":"mgs.data"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}],[{"text":"   ","color":"gray"}, {"translate":"mgs.paid","fallback":"Paid "}],{"score":{"name":"#door_paid","objective":"mgs.data"},"color":"yellow"},{"text":" / ","color":"gray"},{"score":{"name":"#door_total","objective":"mgs.data"},"color":"yellow"}],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #door_price mgs.data run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

