
#> mgs:v5.6.0/zombies/mystery_box/move_anim_land
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/mystery_box/move_anim_tick
#

execute as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ as @e[tag=mgs.mb_presence,tag=!mgs.mb_temp] run tp @s ~ ~ ~
execute as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ as @e[tag=mgs.mb_beam,tag=!mgs.mb_temp] run function mgs:v5.6.0/zombies/mystery_box/raise_beam

# Half a second later the column comes back as a flare, until lightning_end.
execute as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ run function mgs:v5.6.0/zombies/mystery_box/lightning
execute as @e[tag=mgs.mb_beam,tag=!mgs.mb_temp] run data merge entity @s {start_interpolation:9,interpolation_duration:2,transformation:{scale:[2f,48000f,2f]}}

scoreboard players set #mb_move_timer mgs.data 0
data remove storage mgs:zombies mystery_box.result

# The old spot is now inactive: rebuild the grayed crates at every inactive spot.
function mgs:v5.6.0/zombies/mystery_box/refresh_disabled

# Unset when the spot has no name.
function mgs:v5.6.0/zombies/mystery_box/read_location_name

execute unless data storage mgs:zombies mystery_box.current_name run tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.the_mystery_box_has_arrived_at_a_new_location","fallback":"The Mystery Box has arrived at a new location!","color":"yellow"}]
execute if data storage mgs:zombies mystery_box.current_name run tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.the_mystery_box_has_arrived_at","fallback":"The Mystery Box has arrived at ","color":"yellow"},{"storage":"mgs:zombies","nbt":"mystery_box.current_name","color":"gold","bold":true},"!"]
execute as @n[tag=mgs.mystery_box_active] at @s run playsound mgs:zombies/mystery_box/land ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0

