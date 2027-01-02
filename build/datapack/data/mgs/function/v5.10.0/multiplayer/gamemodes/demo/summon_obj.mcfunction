
#> mgs:v5.10.0/multiplayer/gamemodes/demo/summon_obj
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/demo/setup
#			mgs:v5.10.0/multiplayer/gamemodes/demo/summon_obj
#

execute store result score #rx mgs.data run data get storage mgs:temp _demo_iter[0][0]
execute store result score #ry mgs.data run data get storage mgs:temp _demo_iter[0][1]
execute store result score #rz mgs.data run data get storage mgs:temp _demo_iter[0][2]
scoreboard players operation #rx mgs.data += #gm_base_x mgs.data
scoreboard players operation #ry mgs.data += #gm_base_y mgs.data
scoreboard players operation #rz mgs.data += #gm_base_z mgs.data
execute store result storage mgs:temp _demo_pos.x double 1 run scoreboard players get #rx mgs.data
execute store result storage mgs:temp _demo_pos.y double 1 run scoreboard players get #ry mgs.data
execute store result storage mgs:temp _demo_pos.z double 1 run scoreboard players get #rz mgs.data

execute if score #demo_site_idx mgs.data matches 0 run data modify storage mgs:temp _demo_pos merge value {label:"A",dot:"mgs:zone_a"}
execute if score #demo_site_idx mgs.data matches 1 run data modify storage mgs:temp _demo_pos merge value {label:"B",dot:"mgs:zone_b"}
execute if score #demo_site_idx mgs.data matches 2 run data modify storage mgs:temp _demo_pos merge value {label:"C",dot:"mgs:zone_c"}
execute if score #demo_site_idx mgs.data matches 3 run data modify storage mgs:temp _demo_pos merge value {label:"D",dot:"mgs:zone_d"}
execute if score #demo_site_idx mgs.data matches 4 run data modify storage mgs:temp _demo_pos merge value {label:"E",dot:"mgs:zone_e"}
scoreboard players add #demo_site_idx mgs.data 1

# Where the blocks under the site are put aside, and the dimension they come back to.
execute store result score #site_slot mgs.data run data get storage mgs:multiplayer site_backups
scoreboard players remove #site_slot mgs.data 30000000
execute store result storage mgs:temp _demo_pos.slot int 1 run scoreboard players get #site_slot mgs.data
data modify storage mgs:temp _demo_pos.dimension set from storage mgs:temp _enter.dimension

function mgs:v5.10.0/multiplayer/gamemodes/demo/summon_obj_at with storage mgs:temp _demo_pos
data remove storage mgs:temp _demo_iter[0]
execute if data storage mgs:temp _demo_iter[0] run function mgs:v5.10.0/multiplayer/gamemodes/demo/summon_obj

