
#> mgs:v5.10.0/multiplayer/gamemodes/snd/place_loose_bomb
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/multiplayer/gamemodes/snd/spawn_loose_bomb
#			mgs:v5.10.0/multiplayer/gamemodes/snd/spawn_loose_bomb
#

scoreboard players set #snd_bomb_grounded mgs.data 1
summon minecraft:marker ~ ~ ~ {Tags:["mgs.snd_loose","mgs.snd_loose_at","mgs.multiplayer_entity"]}
summon minecraft:block_display ~ ~ ~ {Tags:["mgs.snd_loose","mgs.multiplayer_entity"],block_state:"minecraft:tnt",transformation:{translation:[-0.25f,0.0f,-0.25f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.5f,0.5f,0.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
summon minecraft:text_display ~ ~ ~ {Tags:["mgs.snd_loose","mgs.multiplayer_entity"],billboard:"vertical",background:0,text:[{"text":"💣 ","color":"white"},{"translate":"mgs.bomb","fallback":"BOMB","color":"gold","bold":true}],transformation:{translation:[0.0f,1.1f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5f,1.5f,1.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},shadow:true,see_through:true}

