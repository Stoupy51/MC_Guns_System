
#> mgs:v5.10.0/zombies/barricades/on_repairer_valid
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/barricades/handle_repair
#

# Run as the repairing player.
scoreboard players set #barricade_repair_valid mgs.data 1
scoreboard players set #barricade_done mgs.data 30
scoreboard players operation #barricade_done mgs.data -= #barricade_rp_cur mgs.data
scoreboard players operation #gauge mgs.data = #barricade_done mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #30 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
data modify storage smithed.actionbar:input message set value {json:["🔧  ",{"translate":"mgs.repairing","fallback":"Repairing  ","color":"aqua"},{"storage":"mgs:temp","nbt":"gauge.text","interpret":true,"color":"aqua"}],priority:"conditional",freeze:2}
function #smithed.actionbar:message

