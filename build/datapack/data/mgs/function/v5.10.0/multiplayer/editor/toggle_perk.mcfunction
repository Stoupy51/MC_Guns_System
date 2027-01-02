
#> mgs:v5.10.0/multiplayer/editor/toggle_perk
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/pick_perk with storage mgs:temp
#
# @args		_toggle_perk (unknown)
#

$execute if data storage mgs:temp editor{perks:["$(_toggle_perk)"]} run return run function mgs:v5.10.0/multiplayer/editor/remove_perk

execute store result score #perk_count mgs.data run data get storage mgs:temp editor.perks
execute if score #perk_count mgs.data matches 3.. run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.max_3_perks_allowed","fallback":"Max 3 perks allowed!","color":"red"}]
execute if score #perk_count mgs.data matches 3.. run return fail

# Snapshot, add, commit (reverts on overflow).
data modify storage mgs:temp _ed_bak set from storage mgs:temp editor
$data modify storage mgs:temp editor.perks append value "$(_toggle_perk)"
return run function mgs:v5.10.0/multiplayer/editor/commit_check

