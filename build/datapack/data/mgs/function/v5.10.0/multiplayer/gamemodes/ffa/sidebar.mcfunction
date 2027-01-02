
#> mgs:v5.10.0/multiplayer/gamemodes/ffa/sidebar
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/preload_complete
#			mgs:v5.10.0/multiplayer/timer_display
#			mgs:v5.10.0/multiplayer/gamemodes/ffa/on_kill
#

data modify storage mgs:temp sidebar set value {title:{translate:"mgs.free_for_all",fallback:"Free For All",color:"gold",bold:true},rows:[[" ⏱ ",[{score:{name:"#timer_min",objective:"mgs.data"},"color":"yellow"},{text:":"},{score:{name:"#timer_tens",objective:"mgs.data"}},{score:{name:"#timer_ones",objective:"mgs.data"}}]]," ",[[{text:" ",color:"gray"}, {translate:"mgs.first_to",fallback:"First to "}],{score:{name:"#score_limit",objective:"mgs.data"},color:"white"}]," "]}

scoreboard players set @a mgs.mp.ffa_rank 0
tag @a[scores={mgs.mp.in_game=1}] add mgs.ffa_candidate

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 1
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=1}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 1. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=1}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=1}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=1}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 2
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=2}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 2. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=2}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=2}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=2}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 3
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=3}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 3. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=3}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=3}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=3}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 4
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=4}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 4. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=4}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=4}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=4}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 5
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=5}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 5. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=5}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=5}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=5}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 6
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=6}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 6. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=6}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=6}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=6}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 7
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=7}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 7. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=7}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=7}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=7}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 8
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=8}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 8. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=8}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=8}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=8}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 9
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=9}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 9. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=9}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=9}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=9}]",objective:"mgs.mp.kills"},color:"white"}]

execute unless entity @a[tag=mgs.ffa_candidate] run return run function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar
scoreboard players set #ffa_max mgs.data -1
execute as @a[tag=mgs.ffa_candidate] run scoreboard players operation #ffa_max mgs.data > @s mgs.mp.kills
tag @a remove mgs.ffa_top
execute as @a[tag=mgs.ffa_candidate] if score @s mgs.mp.kills = #ffa_max mgs.data run tag @s add mgs.ffa_top
execute as @p[tag=mgs.ffa_top,sort=arbitrary] run scoreboard players set @s mgs.mp.ffa_rank 10
tag @a[tag=mgs.ffa_top] remove mgs.ffa_top
execute as @a[scores={mgs.mp.ffa_rank=10}] run tag @s remove mgs.ffa_candidate
data modify storage mgs:temp sidebar.rows append value [[{text:" 10. ",color:"gold"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@a[scores={mgs.mp.ffa_rank=10}]","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@a[scores={mgs.mp.ffa_rank=10}]","color":"yellow"}]],{score:{name:"@a[scores={mgs.mp.ffa_rank=10}]",objective:"mgs.mp.kills"},color:"white"}]

tag @a remove mgs.ffa_candidate
function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar

