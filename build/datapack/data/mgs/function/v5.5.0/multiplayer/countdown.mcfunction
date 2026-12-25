
#> mgs:v5.5.0/multiplayer/countdown
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/multiplayer/preload_complete
#			mgs:v5.5.0/multiplayer/countdown 20t [ scheduled ]
#

execute unless data storage mgs:multiplayer game{state:"preparing"} run return 0
execute if score #mp_prep mgs.data matches ..0 run return 0

function mgs:v5.5.0/multiplayer/read_gamemode_name
title @a[scores={mgs.mp.in_game=1..}] times 0 25 10
title @a[scores={mgs.mp.in_game=1..}] subtitle ["",{"storage":"mgs:temp","nbt":"gamemode_name","interpret":true},"   ",{"score":{"name":"#mp_prep","objective":"mgs.data"},"color":"yellow","bold":true}]
title @a[scores={mgs.mp.in_game=1..}] title {"storage":"mgs:multiplayer","nbt":"game.map.name","interpret":true,"color":"gold","bold":true}
execute if score #mp_prep mgs.data matches ..3 as @a[scores={mgs.mp.in_game=1..}] at @s run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 1

scoreboard players remove #mp_prep mgs.data 1
schedule function mgs:v5.5.0/multiplayer/countdown 20t

