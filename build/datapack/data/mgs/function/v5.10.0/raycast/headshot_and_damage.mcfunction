
#> mgs:v5.10.0/raycast/headshot_and_damage
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/raycast/on_exit_point [ as @e[tag=mgs.raycast_target] ]
#

tag @s remove mgs.raycast_target

scoreboard players set #is_headshot mgs.data 0
scoreboard players set #headshot_multiplier mgs.data 1000

# Middle of the trajectory through the hitbox: ((entry + exit) / 2) on each axis.
execute store result score #entry_x mgs.data run scoreboard players get $raycast.entry_point.x bs.lambda
execute store result score #entry_y mgs.data run scoreboard players get $raycast.entry_point.y bs.lambda
execute store result score #entry_z mgs.data run scoreboard players get $raycast.entry_point.z bs.lambda
scoreboard players operation #entry_x mgs.data += $raycast.exit_point.x bs.lambda
scoreboard players operation #entry_y mgs.data += $raycast.exit_point.y bs.lambda
scoreboard players operation #entry_z mgs.data += $raycast.exit_point.z bs.lambda
scoreboard players operation #entry_x mgs.data /= #2 mgs.data
scoreboard players operation #entry_y mgs.data /= #2 mgs.data
scoreboard players operation #entry_z mgs.data /= #2 mgs.data

# Head box: 0.25 blocks wide, and 0.15 above and below the eyes, which follow the size and the pose of the target.
execute at @s summon minecraft:marker run function mgs:v5.10.0/shared/probe_pos
execute store result score #feet_y mgs.data run data get storage mgs:temp _probe_pos[1] 1000
execute at @s anchored eyes positioned ^ ^ ^ summon minecraft:marker run function mgs:v5.10.0/shared/probe_pos
execute store result score #eyes_y mgs.data run data get storage mgs:temp _probe_pos[1] 1000
scoreboard players operation #entry_y mgs.data += #feet_y mgs.data
scoreboard players operation #entry_y mgs.data -= #eyes_y mgs.data
execute unless score #entry_y mgs.data matches -150..150 at @s run return run function mgs:v5.10.0/raycast/apply_damage

scoreboard players operation #dist_sq mgs.data = #entry_x mgs.data
scoreboard players operation #dist_sq mgs.data *= #entry_x mgs.data
scoreboard players operation #entry_z mgs.data *= #entry_z mgs.data
scoreboard players operation #dist_sq mgs.data += #entry_z mgs.data

# https://docs.mcbookshelf.dev/en/latest/modules/math/#square-root
scoreboard players operation $math.isqrt.x bs.in = #dist_sq mgs.data
function #bs.math:isqrt
scoreboard players operation #distance mgs.data = $math.isqrt bs.out

# Further than 0.125 blocks from the head's axis: a body shot.
execute if score #distance mgs.data matches 126.. at @s run return run function mgs:v5.10.0/raycast/apply_damage

# 1500 - distance x 2 in multiplayer, or the weapon's Zombies multiplier instead of 1500.
scoreboard players set #headshot_multiplier mgs.data 1500
execute if score @n[tag=mgs.ticking] mgs.zb.in_game matches 1 if data storage mgs:gun all.stats.zombies_headshot store result score #headshot_multiplier mgs.data run data get storage mgs:gun all.stats.zombies_headshot 1000
scoreboard players operation #distance mgs.data *= #2 mgs.data
scoreboard players operation #headshot_multiplier mgs.data -= #distance mgs.data

scoreboard players operation #damage mgs.data *= #headshot_multiplier mgs.data
scoreboard players operation #damage mgs.data /= #1000 mgs.data

scoreboard players set #is_headshot mgs.data 1
execute at @s run function mgs:v5.10.0/raycast/apply_damage

