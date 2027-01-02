
#> mgs:v5.10.0/zombies/revive/spawn_downed_body
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/on_down
#			mgs:v5.10.0/zombies/whos_who/on_down
#			mgs:v5.10.0/zombies/revive/body_missing [ at @s ]
#

# The camera, in the eyes of the player, has to tick before the body (see hold_view).
summon minecraft:item_display ~ ~0.6 ~ {Tags:["mgs.downed_cam","mgs.downed_cam_new","mgs.zombies_entity"],teleport_duration:1}
execute if predicate mgs:v5.10.0/input/sneak run tp @n[tag=mgs.downed_cam_new] ~ ~0.8 ~
scoreboard players operation @n[tag=mgs.downed_cam_new] mgs.zb.downed_id = @s mgs.zb.downed_id
tag @n[tag=mgs.downed_cam_new] remove mgs.downed_cam_new

# Glowing, so the squad finds a body on the floor in a horde before it bleeds out.
summon minecraft:mannequin ~ ~0.5 ~ {Invulnerable:1b,Glowing:1b,pose:"swimming",hide_description:true,Tags:["mgs.downed_mannequin","mgs.downed_new","mgs.zombies_entity"]}
data modify entity @n[tag=mgs.downed_new] Rotation set from entity @s Rotation

team join mgs.downed @n[tag=mgs.downed_new]
scoreboard players operation @n[tag=mgs.downed_new] mgs.zb.downed_id = @s mgs.zb.downed_id

data modify entity @n[tag=mgs.downed_new] equipment set from entity @s equipment
data remove entity @n[tag=mgs.downed_new] equipment.offhand

# The get_username loot table gives a player_head with the profile, for the skin and the name.
loot replace entity @n[tag=mgs.downed_new] weapon.mainhand loot mgs:get_username
data modify entity @n[tag=mgs.downed_new] profile set from entity @n[tag=mgs.downed_new] equipment.mainhand.components."minecraft:profile"
data modify storage mgs:temp rv_name set from entity @n[tag=mgs.downed_new] equipment.mainhand.components."minecraft:profile".name
execute unless data storage mgs:temp rv_name run data modify storage mgs:temp rv_name set value "???"
item replace entity @n[tag=mgs.downed_new] weapon.mainhand with minecraft:air
function mgs:v5.10.0/zombies/revive/give_hold_view

# see_through, so the name reads through walls and zombies.
summon minecraft:text_display ~ ~2 ~ {Tags:["mgs.downed_hud","mgs.downed_hud_new","mgs.zombies_entity"],billboard:"vertical",background:0,shadow:1b,see_through:1b,teleport_duration:1,transformation:{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5f,1.5f,1.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},text:[{"text":"...","color":"yellow"},{"text":" ↓","color":"yellow"}]}
function mgs:v5.10.0/zombies/revive/set_hud_name with storage mgs:temp

scoreboard players operation @n[tag=mgs.downed_hud_new] mgs.zb.downed_id = @s mgs.zb.downed_id

tag @e[tag=mgs.downed_new] remove mgs.downed_new
tag @e[tag=mgs.downed_hud_new] remove mgs.downed_hud_new

