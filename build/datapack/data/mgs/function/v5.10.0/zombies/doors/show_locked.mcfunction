
#> mgs:v5.10.0/zombies/doors/show_locked
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/doors/on_hover
#

data modify storage smithed.actionbar:input message set value {json:["","🛠 ",{"storage":"mgs:temp","nbt":"_door_hover_name","color":"yellow","interpret":true},"   ",{"translate":"mgs.locked_until_round","fallback":"Locked until round ","color":"red"},{"score":{"name":"#door_min_round","objective":"mgs.data"},"color":"gold"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message

