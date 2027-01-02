
#> mgs:v5.10.0/shared/drops/spawn
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/shared/drops/drop
#			mgs:v5.10.0/shared/drops/drop
#

scoreboard players set #drop_spawned mgs.data 1

# Lying flat (90° around X), with a random yaw so a batch of drops does not all face one way.
summon minecraft:item_display ~ ~0.05 ~ {Tags:["mgs.dropped_gun","mgs.drop_new","mgs.multiplayer_entity","mgs.missions_entity"],item_display:"ground",transformation:{left_rotation:[0.7071068f,0f,0f,0.7071068f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.75f,0.75f,0.75f]}}
data modify entity @n[tag=mgs.drop_new] item set from storage mgs:temp _dropw
execute store result storage mgs:temp _drop_yaw float 1 run random value -180..179
data modify entity @n[tag=mgs.drop_new] Rotation[0] set from storage mgs:temp _drop_yaw
scoreboard players set @n[tag=mgs.drop_new] mgs.drop_timer 600
tag @n[tag=mgs.drop_new] remove mgs.drop_new

# Pickup hitbox (Bookshelf right-click).
summon minecraft:interaction ~ ~ ~ {width:0.9f,height:0.2f,response:true,Tags:["mgs.drop_int","mgs.drop_new","mgs.multiplayer_entity","mgs.missions_entity"]}
scoreboard players set @n[tag=mgs.drop_new] mgs.drop_timer 600
execute as @n[tag=mgs.drop_new] run function #bs.interaction:on_right_click {run:"function mgs:v5.10.0/shared/drops/pickup",executor:"source"}
tag @n[tag=mgs.drop_new] remove mgs.drop_new

