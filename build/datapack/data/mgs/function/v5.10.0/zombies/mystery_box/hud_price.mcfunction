
#> mgs:v5.10.0/zombies/mystery_box/hud_price
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/hover_at_box
#

data modify storage smithed.actionbar:input message set value {json:[["","🎲 ",{"translate":"mgs.mystery_box","fallback":"Mystery Box","color":"light_purple"}],"   ",{"score":{"name":"#zb_mystery_box_price","objective":"mgs.config"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}]],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #zb_mystery_box_price mgs.config run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

