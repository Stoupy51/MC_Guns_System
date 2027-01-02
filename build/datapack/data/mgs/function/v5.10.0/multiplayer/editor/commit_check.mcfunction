
#> mgs:v5.10.0/multiplayer/editor/commit_check
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/pick_primary
#			mgs:v5.10.0/multiplayer/editor/pick_secondary
#			mgs:v5.10.0/multiplayer/editor/pick_overkill_secondary
#			mgs:v5.10.0/multiplayer/editor/pick_primary_scope
#			mgs:v5.10.0/multiplayer/editor/pick_secondary_scope
#			mgs:v5.10.0/multiplayer/editor/pick_primary_mags
#			mgs:v5.10.0/multiplayer/editor/pick_secondary_mags
#			mgs:v5.10.0/multiplayer/editor/pick_equip_slot1
#			mgs:v5.10.0/multiplayer/editor/pick_equip_slot2
#			mgs:v5.10.0/multiplayer/editor/toggle_perk
#

function mgs:v5.10.0/multiplayer/editor/recompute_points
execute if score @s mgs.mp.edit_points matches 0.. run return 1

data modify storage mgs:temp editor set from storage mgs:temp _ed_bak
function mgs:v5.10.0/multiplayer/editor/recompute_points
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.not_enough_points_for_that","fallback":"Not enough points for that!","color":"red"}]
return fail

