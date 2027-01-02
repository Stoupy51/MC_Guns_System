
#> mgs:v5.10.0/multiplayer/custom/edit
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute store result score #access mgs.data run function mgs:v5.10.0/multiplayer/custom/target {base:70000}
execute unless score #access mgs.data matches 2 run return fail
scoreboard players operation @s mgs.mp.edit_target = #loadout_id mgs.data

# A loadout saved before editor_state cannot be pre-filled.
function mgs:v5.10.0/multiplayer/editor/init_state
execute unless data storage mgs:temp _loadout.editor_state run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.this_loadout_predates_editing_support_rebuild_it_from_scratch_sa","fallback":"This loadout predates editing support. Rebuild it from scratch (saving still overwrites it).","color":"yellow"}]
data modify storage mgs:temp editor set from storage mgs:temp _loadout.editor_state

function mgs:v5.10.0/multiplayer/editor/hub

