
#> mgs:v5.4.4/raycast/headshot_and_damage
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/raycast/on_exit_point [ as @e[tag=mgs.raycast_target] ]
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

# Head box, relative to the entity: 0.25 blocks wide, from 1.525 to 1.775 high.
execute unless score #entry_y mgs.data matches 1525..1775 at @s run return run function mgs:v5.4.4/raycast/apply_damage

scoreboard players operation #dist_sq mgs.data = #entry_x mgs.data
scoreboard players operation #dist_sq mgs.data *= #entry_x mgs.data
scoreboard players operation #entry_z mgs.data *= #entry_z mgs.data
scoreboard players operation #dist_sq mgs.data += #entry_z mgs.data

# https://docs.mcbookshelf.dev/en/latest/modules/math/#square-root
scoreboard players operation $math.isqrt.x bs.in = #dist_sq mgs.data
function #bs.math:isqrt
scoreboard players operation #distance mgs.data = $math.isqrt bs.out

# Further than 0.125 blocks from the head's axis: a body shot.
execute if score #distance mgs.data matches 126.. at @s run return run function mgs:v5.4.4/raycast/apply_damage

# 1500 - distance x 2 in multiplayer, or the weapon's Zombies multiplier instead of 1500.
scoreboard players set #headshot_multiplier mgs.data 1500
execute if score @n[tag=mgs.ticking] mgs.zb.in_game matches 1 if data storage mgs:gun all.stats.zombies_headshot store result score #headshot_multiplier mgs.data run data get storage mgs:gun all.stats.zombies_headshot 1000
scoreboard players operation #distance mgs.data *= #2 mgs.data
scoreboard players operation #headshot_multiplier mgs.data -= #distance mgs.data

scoreboard players operation #damage mgs.data *= #headshot_multiplier mgs.data
scoreboard players operation #damage mgs.data /= #1000 mgs.data

scoreboard players set #is_headshot mgs.data 1
execute at @s run function mgs:v5.4.4/raycast/apply_damage

