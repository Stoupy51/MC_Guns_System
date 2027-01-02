
#> mgs:v5.10.0/missions/countdown
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/preload_complete
#			mgs:v5.10.0/missions/countdown 20t [ scheduled ]
#

execute unless data storage mgs:missions game{state:"preparing"} run return 0
execute if score #mi_prep mgs.data matches ..0 run return 0

title @a[scores={mgs.mi.in_game=1..}] times 0 25 10
title @a[scores={mgs.mi.in_game=1..}] subtitle ["",{"translate":"mgs.kill_all_enemies","fallback":"Kill all enemies"},"   ",{"score":{"name":"#mi_prep","objective":"mgs.data"},"color":"yellow","bold":true}]
title @a[scores={mgs.mi.in_game=1..}] title {"storage":"mgs:missions","nbt":"game.map.name","interpret":true,"color":"gold","bold":true}
execute if score #mi_prep mgs.data matches ..3 as @a[scores={mgs.mi.in_game=1..}] at @s run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 1

scoreboard players remove #mi_prep mgs.data 1
schedule function mgs:v5.10.0/missions/countdown 20t

