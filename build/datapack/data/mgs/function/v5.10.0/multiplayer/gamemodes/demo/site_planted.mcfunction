
#> mgs:v5.10.0/multiplayer/gamemodes/demo/site_planted
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/demo/site_plant_tick
#

scoreboard players set @s mgs.demo_state 1
scoreboard players set @s mgs.demo_fuse 1200
scoreboard players set @s mgs.demo_prog 0
scoreboard players operation @s mgs.demo_owner = #demo_attackers mgs.data

tag @a remove mgs.xp_earner
tag @a[tag=mgs.demo_atk,predicate=mgs:v5.10.0/is_sneaking,gamemode=!spectator,distance=..3.0] add mgs.xp_earner
execute as @a[tag=mgs.xp_earner] run function mgs:v5.10.0/progression/mp/award_bomb_plant

summon minecraft:marker ~ ~ ~ {Tags:["mgs.demo_bomb","mgs.multiplayer_entity"]}
summon minecraft:block_display ~ ~ ~ {Tags:["mgs.demo_bomb_vis","mgs.multiplayer_entity"],block_state:"minecraft:tnt",transformation:{translation:[-0.25f,0.625f,-0.25f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.5f,0.5f,0.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
summon minecraft:text_display ~ ~ ~ {Tags:["mgs.demo_bomb_hud","mgs.multiplayer_entity"],billboard:"vertical",background:0,text:[{"text":"💣 ","color":"white"},{"translate":"mgs.planted","fallback":"PLANTED","color":"red","bold":true}],transformation:{translation:[0.0f,1.4f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5f,1.5f,1.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},shadow:true,see_through:true}
function mgs:v5.10.0/multiplayer/gamemodes/zones/paint {color:"FF3B3B"}

tellraw @a[scores={mgs.mp.in_game=1..},tag=!mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"💣 ","color":"white"},{"translate":"mgs.bomb_planted_at","fallback":"BOMB PLANTED AT ","color":"red","bold":true,"extra":[{"entity":"@s","nbt":"data.label","interpret":true},{"text":"!"}]}]
tellraw @a[tag=mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"💣 ","color":"white"},{"translate":"mgs.bomb_planted_at","fallback":"BOMB PLANTED AT ","color":"red","bold":true,"extra":[{"entity":"@s","nbt":"data.label","interpret":true},{"text":"!"}]},[" ",{"text":"+20 XP","color":"gold"}]]
tag @a remove mgs.xp_earner
playsound minecraft:block.note_block.pling player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 0.5

