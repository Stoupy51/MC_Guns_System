
#> mgs:v5.4.5/zombies/perks/show_no_power
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/perks/on_hover
#

data modify storage smithed.actionbar:input message set value {json:["","🥤 ",{"storage":"mgs:temp","nbt":"_pk_hover_name","color":"light_purple","interpret":true},"   ",{"translate":"mgs.needs_power","fallback":"Needs power","color":"red"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message

