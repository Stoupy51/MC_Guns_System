
#> mgs:v5.10.0/zombies/revive/show_bleeding
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/downed_tick
#

scoreboard players operation #rv_bleed mgs.data = @s mgs.zb.bleed
scoreboard players operation #gauge mgs.data = #rv_bleed mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #1200 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
scoreboard players operation #rv_bleed mgs.data /= #20 mgs.data
data modify storage smithed.actionbar:input message set value {json:["☠  ",{"translate":"mgs.bleeding_out","fallback":"Bleeding out  ","color":"red"},{"storage":"mgs:temp","nbt":"gauge.text","interpret":true,"color":"red"},"  ",{"score":{"name":"#rv_bleed","objective":"mgs.data"}},{"text":"s","color":"gray"}],priority:"override",freeze:2}
function #smithed.actionbar:message

