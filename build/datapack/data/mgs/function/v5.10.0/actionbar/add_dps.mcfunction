
#> mgs:v5.10.0/actionbar/add_dps
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/actionbar/show
#

execute store result score #dps_raw mgs.data run scoreboard players get @s mgs.previous_dps
execute if entity @s[tag=mgs.practice] unless score @s mgs.range_m matches 1.. run return 0
execute if entity @s[tag=mgs.practice] run scoreboard players operation #dps_raw mgs.data = @s mgs.range_dmg

scoreboard players operation #dps_int mgs.data = #dps_raw mgs.data
scoreboard players operation #dps_int mgs.data /= #10 mgs.data
scoreboard players operation #dps_dec mgs.data = #dps_raw mgs.data
scoreboard players operation #dps_dec mgs.data %= #10 mgs.data

data modify storage mgs:temp actionbar.list append value "    "
data modify storage mgs:temp actionbar.list append value {"text":"⚡","color":"#c77e36"}
data modify storage mgs:temp actionbar.list append value " "
data modify storage mgs:temp actionbar.list append value {"score":{"name":"#dps_int","objective":"mgs.data"}}
data modify storage mgs:temp actionbar.list append value {"text":"."}
data modify storage mgs:temp actionbar.list append value {"score":{"name":"#dps_dec","objective":"mgs.data"}}
data modify storage mgs:temp actionbar.list append value " "
execute unless entity @s[tag=mgs.practice] run return run data modify storage mgs:temp actionbar.list append value {"translate":"mgs.dps","fallback":"dps","color":"#c77e36"}
data modify storage mgs:temp actionbar.list append value {"text":"HP   /   ","color":"gold"}
data modify storage mgs:temp actionbar.list append value {"score":{"name":"@s","objective":"mgs.range_m"}}
data modify storage mgs:temp actionbar.list append value {"text":" m","color":"aqua"}

