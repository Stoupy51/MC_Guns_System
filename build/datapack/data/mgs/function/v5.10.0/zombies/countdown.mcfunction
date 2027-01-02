
#> mgs:v5.10.0/zombies/countdown
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/preload_complete
#			mgs:v5.10.0/zombies/countdown 20t [ scheduled ]
#

execute unless data storage mgs:zombies game{state:"preparing"} run return 0
execute if score #zb_prep mgs.data matches ..0 run return 0

title @a[scores={mgs.zb.in_game=1..}] times 0 25 10
title @a[scores={mgs.zb.in_game=1..}] subtitle ["",{"translate":"mgs.get_ready","fallback":"Get ready"},"   ",{"score":{"name":"#zb_prep","objective":"mgs.data"},"color":"yellow","bold":true}]
title @a[scores={mgs.zb.in_game=1..}] title {"storage":"mgs:zombies","nbt":"game.map.name","interpret":true,"color":"gold","bold":true}
execute if score #zb_prep mgs.data matches ..3 as @a[scores={mgs.zb.in_game=1..}] at @s run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 1

scoreboard players remove #zb_prep mgs.data 1
schedule function mgs:v5.10.0/zombies/countdown 20t

