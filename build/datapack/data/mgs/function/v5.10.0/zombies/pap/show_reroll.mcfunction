
#> mgs:v5.10.0/zombies/pap/show_reroll
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/on_hover
#

scoreboard players set #pap_price mgs.data 1000
data modify storage smithed.actionbar:input message set value {json:[["","⚙ ",{"storage":"mgs:temp","nbt":"_pap_machine.name","color":"gold","interpret":true}],"   ",{"score":{"name":"#pap_price","objective":"mgs.data"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}],[{"text":"   ","color":"gray"}, {"translate":"mgs.new_scope_and_camo","fallback":"New scope and camo"}]],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #pap_price mgs.data run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

