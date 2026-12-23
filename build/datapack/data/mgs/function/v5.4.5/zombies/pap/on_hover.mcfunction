
#> mgs:v5.4.5/zombies/pap/on_hover
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/pap/setup_iter {run:"function mgs:v5.4.5/zombies/pap/on_hover",executor:"source"} [ as @n[tag=mgs.pap_new] ]
#

execute store result storage mgs:temp _pap_hover.id int 1 run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.pap.id
function mgs:v5.4.5/zombies/pap/lookup_machine with storage mgs:temp _pap_hover
execute if score @n[tag=bs.interaction.target] mgs.zb.pap.power matches 1 unless score #zb_power mgs.data matches 1 run return run function mgs:v5.4.5/zombies/pap/show_no_power
execute if items entity @s weapon.mainhand *[custom_data~{mgs:{stats:{pap_maxed:true}}}] run return run function mgs:v5.4.5/zombies/pap/show_reroll

execute store result score #pap_price mgs.data run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.pap.price
execute if score #zb_bonfire_sale_timer mgs.data matches 1.. run scoreboard players set #pap_price mgs.data 1000
data modify storage smithed.actionbar:input message set value {json:[["","⚙ ",{"storage":"mgs:temp","nbt":"_pap_machine.name","color":"gold","interpret":true}],"   ",{"score":{"name":"#pap_price","objective":"mgs.data"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}]],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #pap_price mgs.data run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

