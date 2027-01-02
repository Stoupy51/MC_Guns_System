
#> mgs:v5.10.0/zombies/traps/show_no_power
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/traps/on_hover
#

data modify storage smithed.actionbar:input message set value {json:["",{"storage":"mgs:temp","nbt":"_trap_name","interpret":true},"   ",{"translate":"mgs.needs_power","fallback":"Needs power","color":"red"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message

