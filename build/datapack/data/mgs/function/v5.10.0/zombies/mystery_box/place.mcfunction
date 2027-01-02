
#> mgs:v5.10.0/zombies/mystery_box/place
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/setup_pos_iter [ as @n[tag=mgs.mb_new] & at @s ]
#

execute if score @s mgs.mb.roll matches 0 run execute positioned ~ ~0.5 ~ positioned ^ ^0.6 ^0.3 run tp @s ~ ~0.9 ~
execute if score @s mgs.mb.roll matches 1 run execute positioned ~ ~0.5 ~ positioned ^-0.6 ^ ^0.3 run tp @s ~ ~0.9 ~
execute if score @s mgs.mb.roll matches 2 run execute positioned ~ ~0.5 ~ positioned ^ ^-0.6 ^0.3 run tp @s ~ ~0.9 ~
execute if score @s mgs.mb.roll matches 3 run execute positioned ~ ~0.5 ~ positioned ^0.6 ^ ^0.3 run tp @s ~ ~0.9 ~
execute if score @s mgs.mb.roll matches 0 run execute positioned ~ ~0.5 ~ positioned ^0.5 ^0.6 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute if score @s mgs.mb.roll matches 1 run execute positioned ~ ~0.5 ~ positioned ^-0.6 ^0.5 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute if score @s mgs.mb.roll matches 2 run execute positioned ~ ~0.5 ~ positioned ^-0.5 ^-0.6 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute if score @s mgs.mb.roll matches 3 run execute positioned ~ ~0.5 ~ positioned ^0.6 ^-0.5 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute if score @s mgs.mb.roll matches 0 run execute positioned ~ ~0.5 ~ positioned ^-0.5 ^0.6 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute if score @s mgs.mb.roll matches 1 run execute positioned ~ ~0.5 ~ positioned ^-0.6 ^-0.5 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute if score @s mgs.mb.roll matches 2 run execute positioned ~ ~0.5 ~ positioned ^0.5 ^-0.6 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute if score @s mgs.mb.roll matches 3 run execute positioned ~ ~0.5 ~ positioned ^0.6 ^0.5 ^0.05 run summon minecraft:interaction ~ ~0.9 ~ {width:1.0f,height:-2.0f,response:true,Tags:["mgs.hitbox","mgs.hitbox_new","mgs.zombies_entity"]}
execute as @e[type=minecraft:interaction,tag=mgs.hitbox_new] run function #bs.interaction:on_right_click {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/mystery_box/on_right_click"}',executor:"source"}
execute as @e[type=minecraft:interaction,tag=mgs.hitbox_new] run function #bs.interaction:on_hover {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/mystery_box/on_hover"}',executor:"source"}
execute as @e[type=minecraft:interaction,tag=mgs.hitbox_new] run function #bs.interaction:on_left_click {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/mystery_box/on_left_click"}',executor:"source"}
tag @e[type=minecraft:interaction,tag=mgs.hitbox_new] remove mgs.hitbox_new

