
#> mgs:v5.10.0/zombies/traps/show_cooldown
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/traps/on_hover
#

data modify storage smithed.actionbar:input message set value {json:["",{"storage":"mgs:temp","nbt":"_trap_name","interpret":true},"   ",{"translate":"mgs.ready_in","fallback":"Ready in ","color":"gray"},{"score":{"name":"#trap_wait","objective":"mgs.data"},"color":"yellow"},{"text":"s","color":"gray"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message

