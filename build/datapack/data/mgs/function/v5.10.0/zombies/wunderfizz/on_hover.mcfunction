
#> mgs:v5.10.0/zombies/wunderfizz/on_hover
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wunderfizz/setup_iter {run:"function mgs:v5.10.0/zombies/wunderfizz/on_hover",executor:"source"} [ as @n[tag=mgs.wf_new] ]
#

# The player's ready perk: prompt the pick-up instead of the cost.
execute at @n[tag=bs.interaction.target] if entity @n[type=item_display,tag=mgs.wunderfizz_orb,distance=..3,scores={mgs.zb.wf.anim=..0}] if score @s mgs.zb.wf_pid = @n[type=item_display,tag=mgs.wunderfizz_orb,distance=..3] mgs.zb.wf.buyer run return run function mgs:v5.10.0/zombies/wunderfizz/hover_result

execute if score @n[tag=bs.interaction.target] mgs.zb.wf.power matches 1 unless score #zb_power mgs.data matches 1 run return run function mgs:v5.10.0/zombies/wunderfizz/show_no_power
execute store result score #wf_price mgs.data run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.wf.price
data modify storage smithed.actionbar:input message set value {json:[["","🎰 ",{"translate":"mgs.der_wunderfizz","fallback":"Der Wunderfizz","color":"gold"}],"   ",{"score":{"name":"#wf_price","objective":"mgs.data"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}],[{"text":"   ","color":"gray"}, {"translate":"mgs.random_perk_2","fallback":"Random perk"}]],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #wf_price mgs.data run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

