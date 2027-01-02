
#> mgs:v5.10.0/multiplayer/custom/delete
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.10.0/multiplayer/custom/target {base:40000}
execute unless score #access mgs.data matches 2 run return fail
function mgs:v5.10.0/multiplayer/custom/delete_entry with storage mgs:temp _target

# Other players still using it are sorted out at their next spawn (see replace_lost_class).
execute if score @s mgs.mp.default = #loadout_id mgs.data run scoreboard players set @s mgs.mp.default 0
scoreboard players operation #loadout_id mgs.data *= #minus_one mgs.data
execute if score @s mgs.mp.class = #loadout_id mgs.data run scoreboard players set @s mgs.mp.class 0

tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.loadout_deleted","fallback":"Loadout deleted","color":"red"}]
function mgs:v5.10.0/multiplayer/my_loadouts/browse

