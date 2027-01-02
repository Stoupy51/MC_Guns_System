
#> mgs:v5.10.0/stats/board/hologram
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:leaderboard/level_mp [ positioned ~ ~0.5 ~ ]
#			mgs:leaderboard/level_zb [ positioned ~ ~0.5 ~ ]
#			mgs:leaderboard/zb_map [ positioned ~ ~0.5 ~ ]
#			mgs:leaderboard/mi_map [ positioned ~ ~0.5 ~ ]
#

execute unless entity @a[distance=..24] run return run kill @e[type=minecraft:text_display,tag=mgs.lb_text,distance=..0.1]
execute if entity @e[type=minecraft:text_display,tag=mgs.lb_text,distance=..0.1] run return 0

execute store result score #lb_wall mgs.data run data get storage mgs:temp _lb_cb.wall
function mgs:v5.10.0/stats/board/render with storage mgs:temp _lb_cb
scoreboard players set #lb_wall mgs.data 0
data modify storage mgs:temp _lb_text set value ["",{text:"",color:"gold",bold:true},"\n"]
data modify storage mgs:temp _lb_text[1].text set from storage mgs:temp _lb_cb.title
execute if data storage mgs:temp _lb_cb{wall:0} run data modify storage mgs:temp _lb_lines[][-1] set value "\n"
data modify storage mgs:temp _lb_text append from storage mgs:temp _lb_lines[]
execute unless data storage mgs:temp _lb_lines[0] run data modify storage mgs:temp _lb_text append value {translate:"mgs.no_entries_yet",fallback:"No entries yet",color:"gray"}
summon minecraft:text_display ~ ~ ~ {Tags:["mgs.lb_text","mgs.lb_new"],billboard:"fixed",alignment:"center",line_width:250,background:0,shadow:true}
tp @n[type=minecraft:text_display,tag=mgs.lb_new] ~ ~ ~ ~ ~
execute if data storage mgs:temp _lb_cb{wall:1} run data merge entity @n[type=minecraft:text_display,tag=mgs.lb_new] {alignment:"left",line_width:350,transformation:{scale:[0.8f,0.8f,0.8f]}}
execute if data storage mgs:temp _lb_cb{wall:0} run data modify entity @n[type=minecraft:text_display,tag=mgs.lb_new] transformation.scale set value [0.75f,0.75f,0.75f]
data modify entity @n[type=minecraft:text_display,tag=mgs.lb_new] text set from storage mgs:temp _lb_text
tag @e[type=minecraft:text_display,tag=mgs.lb_new] remove mgs.lb_new

