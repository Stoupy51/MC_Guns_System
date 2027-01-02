
#> mgs:v5.10.0/actionbar/add_reload
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/actionbar/show
#

scoreboard players operation #ab_total mgs.data = @s mgs.reload_ticks
scoreboard players operation #ab_done mgs.data = #ab_total mgs.data
scoreboard players operation #ab_done mgs.data += #total_tick mgs.data
scoreboard players operation #ab_done mgs.data -= @s mgs.cooldown
scoreboard players add #ab_done mgs.data 1
scoreboard players operation #gauge mgs.data = #ab_done mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #ab_total mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
data modify storage mgs:temp actionbar.list append value {"storage":"mgs:temp","nbt":"gauge.text","interpret":true,"color":"#c77e36"}

