
#> mgs:v5.10.0/multiplayer/gamemodes/snd/try_pickup
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/tick [ as @a[tag=mgs.snd_alive,gamemode=!spectator] & at @s ]
#

execute if score #snd_attackers mgs.data matches 1 unless score @s mgs.mp.team matches 1 run return fail
execute if score #snd_attackers mgs.data matches 2 unless score @s mgs.mp.team matches 2 run return fail
# Two attackers can reach it on the same tick.
execute if entity @a[tag=mgs.snd_carrier] run return fail

tag @s add mgs.snd_carrier
kill @e[tag=mgs.snd_loose]

# The label follows by teleport (an entity cannot ride a player) and marks where the bomb drops if the carrier dies.
summon minecraft:text_display ~ ~ ~ {Tags:["mgs.snd_carrier_label","mgs.multiplayer_entity"],billboard:"vertical",background:0,teleport_duration:1,text:[{"text":"💣","color":"white"}],transformation:{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5f,1.5f,1.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},shadow:true,see_through:false}

tag @a remove mgs.xp_earner
tag @s add mgs.xp_earner
tellraw @a[scores={mgs.mp.in_game=1..},tag=!mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"💣 ","color":"white"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s"}],[{"text":" ","color":"gold"}, {"translate":"mgs.picked_up_the_bomb","fallback":"picked up the bomb!"}]]
tellraw @a[tag=mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"💣 ","color":"white"},["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s"}],[{"text":" ","color":"gold"}, {"translate":"mgs.picked_up_the_bomb","fallback":"picked up the bomb!"}],[" ",{"text":"+2 XP","color":"gold"}]]
execute as @a[tag=mgs.xp_earner] run function mgs:v5.10.0/progression/mp/award_bomb_pickup
tag @a remove mgs.xp_earner
playsound minecraft:item.armor.equip_chain player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 1.2

