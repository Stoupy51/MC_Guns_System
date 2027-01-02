
#> mgs:v5.10.0/raycast/main
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/shoot [ anchored eyes & positioned ^ ^ ^ ]
#			mgs:v5.10.0/mob/shoot [ anchored eyes & positioned ^ ^ ^ ]
#

# A copy, so pellets do not modify the original.
data modify storage mgs:temp damage set from storage mgs:gun all.stats.damage

tp @s ~ ~ ~ ~ ~
function mgs:v5.10.0/raycast/accuracy/apply_spread

# Each sound type plays once per shot.
scoreboard players set #played_water mgs.data 0
scoreboard players set #played_glass mgs.data 0
scoreboard players set #played_cloth mgs.data 0
scoreboard players set #played_dirt mgs.data 0
scoreboard players set #played_mud mgs.data 0
scoreboard players set #played_wood mgs.data 0
scoreboard players set #played_plant mgs.data 0
scoreboard players set #played_solid mgs.data 0
scoreboard players set #played_soft mgs.data 0
scoreboard players set #next_air_particle mgs.data 0

data modify storage mgs:input with set value {}
data modify storage mgs:input with.blocks set value "function #bs.hitbox:callback/get_block_shape_with_fluid"
data modify storage mgs:input with.entities set value "!global.ignore"
data modify storage mgs:input with.piercing set value 10
data modify storage mgs:input with.max_distance set value 128
data modify storage mgs:input with.ignored_blocks set value "#mgs:v5.10.0/empty"
data modify storage mgs:input with.ignored_entities set value "#mgs:ignore"
data modify storage mgs:input with.on_entry_point set value "function mgs:v5.10.0/raycast/on_entry_point"
data modify storage mgs:input with.on_targeted_block set value "function mgs:v5.10.0/raycast/on_targeted_block"
data modify storage mgs:input with.on_targeted_entity set value "function mgs:v5.10.0/raycast/on_targeted_entity"
data modify storage mgs:input with.on_exit_point set value "function mgs:v5.10.0/raycast/on_exit_point"

execute if score #practice mgs.data matches 1 run data modify storage mgs:input with set value {blocks:true,entities:"mgs.dummy",max_distance:72,ignored_blocks:"#mgs:v5.10.0/empty",on_targeted_entity:"function mgs:v5.10.0/raycast/on_targeted_entity",on_exit_point:"function mgs:v5.10.0/raycast/on_exit_point"}
# https://docs.mcbookshelf.dev/en/latest/modules/raycast.html#run-the-raycast
execute at @s run function #bs.raycast:run with storage mgs:input

kill @s

