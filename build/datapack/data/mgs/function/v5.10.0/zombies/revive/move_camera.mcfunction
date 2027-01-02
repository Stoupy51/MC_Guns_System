
#> mgs:v5.10.0/zombies/revive/move_camera
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/downed_tick [ at @n[tag=mgs.downed_mine_temp] & as @e[tag=mgs.downed_cam,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] ]
#

execute if score @s mgs.data matches 11.. run return run tp @s ^ ^2 ^-3

scoreboard players add @s mgs.data 1

execute if score @s mgs.data matches 1 run tp @s ^ ^0.133 ^-0.070

execute if score @s mgs.data matches 2 run tp @s ^ ^0.267 ^-0.261

execute if score @s mgs.data matches 3 run tp @s ^ ^0.447 ^-0.548

execute if score @s mgs.data matches 4 run tp @s ^ ^0.657 ^-0.902

execute if score @s mgs.data matches 5 run tp @s ^ ^0.887 ^-1.296

execute if score @s mgs.data matches 6 run tp @s ^ ^1.122 ^-1.704

execute if score @s mgs.data matches 7 run tp @s ^ ^1.352 ^-2.098

execute if score @s mgs.data matches 8 run tp @s ^ ^1.563 ^-2.452

execute if score @s mgs.data matches 9 run tp @s ^ ^1.742 ^-2.739

execute if score @s mgs.data matches 10 run tp @s ^ ^1.876 ^-2.930

execute if score @s mgs.data matches 11 run tp @s ^ ^1.955 ^-3.000

scoreboard players set #crawl_vy mgs.data -45

# Hidden until then, or the camera would pass right in front of it.
execute if score @s mgs.data matches 11 run data modify entity @n[tag=mgs.downed_hud,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] text_opacity set value -1b

