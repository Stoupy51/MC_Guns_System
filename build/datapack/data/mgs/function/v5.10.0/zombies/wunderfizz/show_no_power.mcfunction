
#> mgs:v5.10.0/zombies/wunderfizz/show_no_power
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wunderfizz/on_hover
#

data modify storage smithed.actionbar:input message set value {json:["","🎰 ",{"translate":"mgs.der_wunderfizz","fallback":"Der Wunderfizz","color":"gold"},"   ",{"translate":"mgs.needs_power","fallback":"Needs power","color":"red"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message

