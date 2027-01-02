
#> mgs:v5.10.0/zombies/revive/show_reviver_bar_normal
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/show_reviver_bar
#

scoreboard players operation #gauge mgs.data = #rv_reviver_disp mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #60 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
data modify storage smithed.actionbar:input message set value {json:["💉  ",{"translate":"mgs.reviving","fallback":"Reviving  ","color":"yellow"},{"storage":"mgs:temp","nbt":"gauge.text","interpret":true,"color":"yellow"}],priority:"override",freeze:2}
function #smithed.actionbar:message

