
#> mgs:v5.10.0/zombies/powerups/spawn_type
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"max_ammo",type_num:1,label:'{"translate":"mgs.max_ammo","fallback":"Max Ammo","color":"aqua","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"insta_kill",type_num:2,label:'{"translate":"mgs.insta_kill","fallback":"Insta Kill","color":"red","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"double_points",type_num:3,label:'{"translate":"mgs.double_points","fallback":"Double Points","color":"yellow","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"carpenter",type_num:4,label:'{"translate":"mgs.carpenter","fallback":"Carpenter","color":"gold","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"nuke",type_num:5,label:'{"translate":"mgs.nuke","fallback":"Nuke","color":"red","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"unlimited_ammo",type_num:6,label:'{"translate":"mgs.unlimited_ammo","fallback":"Unlimited Ammo","color":"green","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"random_perk",type_num:7,label:'{"translate":"mgs.random_perk","fallback":"Random Perk","color":"light_purple","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"free_pap",type_num:8,label:'{"translate":"mgs.free_pap","fallback":"Free PAP","color":"aqua","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"cash_drop",type_num:9,label:'{"translate":"mgs.cash_drop","fallback":"Cash Drop","color":"green","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"fire_sale",type_num:10,label:'{"translate":"mgs.fire_sale","fallback":"Fire Sale","color":"light_purple","bold":true}'}
#			mgs:v5.10.0/zombies/powerups/spawn_display {x:$(x),y:$(y),z:$(z),uid:$(uid),type:"bonfire_sale",type_num:11,label:'{"translate":"mgs.bonfire_sale","fallback":"Bonfire Sale","color":"gold","bold":true}'}
#
# @args		x (int)
#			y (int)
#			z (int)
#			type (string)
#			uid (int)
#			type_num (int)
#			label (string)
#

$summon minecraft:item $(x) $(y) $(z) {Tags:["mgs.pu_item","mgs.pu_item_new","mgs.zombies_entity"],PickupDelay:32767,Invulnerable:1b,Item:{id:"minecraft:nether_star",count:1,components:{"minecraft:item_model":"mgs:powerup/$(type)","minecraft:enchantment_glint_override":false,"minecraft:custom_data":{mgs:{powerup_uid:$(uid),powerup_model:"mgs:powerup/$(type)"}}}}}
$scoreboard players set @n[type=minecraft:item,tag=mgs.pu_item_new] mgs.zb.pu.type $(type_num)
scoreboard players set @n[type=minecraft:item,tag=mgs.pu_item_new] mgs.zb.pu.timer 530
tag @n[type=minecraft:item,tag=mgs.pu_item_new] remove mgs.pu_item_new

# Live count gating the per-item scans in game_tick. pu_item is Invulnerable, so it only dies through tracked paths.
scoreboard players add #pu_active mgs.data 1
$execute positioned $(x) $(y) $(z) run summon minecraft:text_display ~ ~1.0 ~ {Tags:["mgs.pu_text","mgs.zombies_entity"],text:$(label),billboard:"vertical",background:0,shadow:true,brightness:{sky:15,block:15},view_range:64.0f,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.5f,1.5f,1.5f]}}

execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/powerups/item/spawn ambient @s ~ ~ ~ 0.7 1.0

