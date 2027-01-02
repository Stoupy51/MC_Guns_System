
#> mgs:v5.10.0/zombies/mystery_box/move_anim_land
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/move_anim_tick
#

execute as @e[tag=mgs.mb_presence,tag=!mgs.mb_temp,tag=!mgs.mb_beam] run data merge entity @s {width:0f,height:0f}

# The light comes back as a flare half a second after the lightning, which it would hide, until lightning_end.
execute as @e[tag=mgs.mb_beam,tag=!mgs.mb_temp] run data merge entity @s {start_interpolation:4,interpolation_duration:2,transformation:{scale:[2f,48000f,2f]}}

scoreboard players set #mb_move_timer mgs.data 0
data remove storage mgs:zombies mystery_box.result
execute at @n[tag=mgs.mystery_box_active] run function mgs:v5.10.0/zombies/waypoints/mystery_box

# The old spot is now inactive: rebuild the grayed crates at every inactive spot.
function mgs:v5.10.0/zombies/mystery_box/refresh_disabled

# Unset when the spot has no name.
function mgs:v5.10.0/zombies/mystery_box/read_location_name

execute unless data storage mgs:zombies mystery_box.current_name run tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.the_mystery_box_has_arrived_at_a_new_location","fallback":"The Mystery Box has arrived at a new location!","color":"yellow"}]
execute if data storage mgs:zombies mystery_box.current_name run tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.the_mystery_box_has_arrived_at","fallback":"The Mystery Box has arrived at ","color":"yellow"},{"storage":"mgs:zombies","nbt":"mystery_box.current_name","color":"gold","bold":true},"!"]

