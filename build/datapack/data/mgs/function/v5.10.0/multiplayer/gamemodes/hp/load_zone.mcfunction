
#> mgs:v5.10.0/multiplayer/gamemodes/hp/load_zone
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/hp/setup
#			mgs:v5.10.0/multiplayer/gamemodes/hp/rotate
#

# A fresh hill is uncaptured: the next side to hold it alone earns the capture bonus.
scoreboard players set #hp_xp_captured mgs.data 0

kill @e[tag=mgs.hp_marker]
kill @e[tag=mgs.hp_label]

execute store result score #rx mgs.data run data get storage mgs:multiplayer game.hp_zones[0][0]
execute store result score #ry mgs.data run data get storage mgs:multiplayer game.hp_zones[0][1]
execute store result score #rz mgs.data run data get storage mgs:multiplayer game.hp_zones[0][2]
scoreboard players operation #rx mgs.data += #gm_base_x mgs.data
scoreboard players operation #ry mgs.data += #gm_base_y mgs.data
scoreboard players operation #rz mgs.data += #gm_base_z mgs.data
execute store result storage mgs:temp _hp_pos.x double 1 run scoreboard players get #rx mgs.data
execute store result storage mgs:temp _hp_pos.y double 1 run scoreboard players get #ry mgs.data
execute store result storage mgs:temp _hp_pos.z double 1 run scoreboard players get #rz mgs.data

# "HP" for maps with more than 5 zones.
data modify storage mgs:temp _hp_pos merge value {label:"HP",dot:"minecraft:default"}
execute if score #hp_zone_idx mgs.data matches 0 run data modify storage mgs:temp _hp_pos merge value {label:"A",dot:"mgs:zone_a"}
execute if score #hp_zone_idx mgs.data matches 1 run data modify storage mgs:temp _hp_pos merge value {label:"B",dot:"mgs:zone_b"}
execute if score #hp_zone_idx mgs.data matches 2 run data modify storage mgs:temp _hp_pos merge value {label:"C",dot:"mgs:zone_c"}
execute if score #hp_zone_idx mgs.data matches 3 run data modify storage mgs:temp _hp_pos merge value {label:"D",dot:"mgs:zone_d"}
execute if score #hp_zone_idx mgs.data matches 4 run data modify storage mgs:temp _hp_pos merge value {label:"E",dot:"mgs:zone_e"}
scoreboard players add #hp_zone_idx mgs.data 1

function mgs:v5.10.0/multiplayer/gamemodes/hp/summon_marker with storage mgs:temp _hp_pos
scoreboard players set @e[type=minecraft:marker,tag=mgs.hp_marker] mgs.mp.zone_holder 0
scoreboard players set #zone_holder mgs.data 0
function mgs:v5.10.0/multiplayer/gamemodes/hp/sidebar
tellraw @a[scores={mgs.mp.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"⚡ ","color":"white"},{"translate":"mgs.hardpoint_2","fallback":"Hardpoint ","color":"light_purple"},{"storage":"mgs:temp","nbt":"_hp_pos.label","color":"yellow","interpret":true},[{"text":" ","color":"light_purple"}, {"translate":"mgs.active","fallback":"active!"}]]
playsound minecraft:block.note_block.chime player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 1.0

