
#> mgs:v5.10.0/zombies/traps/turret_settle
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/traps/active_tick
#

scoreboard players operation #turret_tid mgs.data = @s mgs.zb.trap.id
execute as @e[tag=mgs.trap_head,predicate=mgs:v5.10.0/zombies/traps/turret_id_match] if items entity @s contents *[item_model="mgs:turret_head_fire"] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0f,0f]},item:{components:{"minecraft:item_model":"mgs:turret_head"}}}

