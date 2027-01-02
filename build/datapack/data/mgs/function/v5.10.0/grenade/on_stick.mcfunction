
#> mgs:v5.10.0/grenade/on_stick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/move_semtex {scale:0.001,with:{blocks:true,entities:"!mgs.temp_shooter",ignored_blocks:"#mgs:v5.10.0/projectile_pass_through",on_collision:"function mgs:v5.10.0/grenade/on_stick"}}
#

function #bs.move:callback/stick

# The tick skips movement.
tag @s add mgs.grenade_stuck

# hit_flag -1 is an entity.
execute if score $move.hit_flag bs.lambda matches -1 run tag @s add mgs.stuck_to_entity

# A web grenade bursts at once on a mob hit, but waits its fuse on a surface.
execute if score $move.hit_flag bs.lambda matches -1 if data entity @s data.config{grenade_type:"web"} at @s run return run function mgs:v5.10.0/grenade/detonate

playsound minecraft:block.honey_block.place player @a[distance=..32] ~ ~ ~ 1 1.2

