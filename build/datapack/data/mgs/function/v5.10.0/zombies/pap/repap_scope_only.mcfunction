
#> mgs:v5.10.0/zombies/pap/repap_scope_only
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/on_right_click with storage mgs:temp _pap
#
# @args		slot (unknown)
#

execute unless score @s mgs.zb.points matches 1000.. run return run function mgs:v5.10.0/zombies/pap/deny_not_enough_points_scope

scoreboard players remove @s mgs.zb.points 1000

# Saved so the item can be restored after the scope roll.
data modify storage mgs:temp _pap_old_weapon set from storage mgs:temp _pap_extract.weapon
data modify storage mgs:temp _pap_pre_cosm_models set from storage mgs:temp _pap_extract.stats.models
data remove storage mgs:temp _pap_pre_cosm_scope_level
execute if data storage mgs:temp _pap_extract.stats.scope_level run data modify storage mgs:temp _pap_pre_cosm_scope_level set from storage mgs:temp _pap_extract.stats.scope_level

# Re-rolled until it differs from the current scope.
function mgs:v5.10.0/zombies/pap/randomize_scope_different with storage mgs:temp _pap_extract.stats

# Uses the new scoped weapon_id, same base_weapon.
function mgs:v5.10.0/zombies/pap/randomize_camo with storage mgs:temp _pap_extract.stats

# Applied mid-animation, keyed by machine id.
data modify storage mgs:temp _pap_cosm_store set value {}
execute store result storage mgs:temp _pap_cosm_store.id int 1 run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.pap.id
data modify storage mgs:temp _pap_cosm_store.models set from storage mgs:temp _pap_extract.stats.models
data modify storage mgs:temp _pap_cosm_store.weapon set from storage mgs:temp _pap_extract.weapon
execute if data storage mgs:temp _pap_extract.stats.scope_level run data modify storage mgs:temp _pap_cosm_store.scope_level set from storage mgs:temp _pap_extract.stats.scope_level
function mgs:v5.10.0/zombies/pap/anim/store_cosmetics with storage mgs:temp _pap_cosm_store

# The item enters the machine with its current look.
data modify storage mgs:temp _pap_extract.stats.models set from storage mgs:temp _pap_pre_cosm_models
data modify storage mgs:temp _pap_extract.weapon set from storage mgs:temp _pap_old_weapon
data remove storage mgs:temp _pap_extract.stats.scope_level
execute if data storage mgs:temp _pap_pre_cosm_scope_level run data modify storage mgs:temp _pap_extract.stats.scope_level set from storage mgs:temp _pap_pre_cosm_scope_level

# The held item's ammo is -1 (live in the score): left so, it would take the score of whatever weapon is held when it comes back.
execute store result storage mgs:temp _pap_extract.stats.remaining_bullets int 1 run scoreboard players get @s mgs.remaining_bullets
execute if data storage mgs:temp _pap_extract.stats.dual_wield store result storage mgs:temp _pap_extract.stats.dual_wield.remaining_bullets int 1 run scoreboard players get @s mgs.left_bullets
$item modify entity @s $(slot) mgs:v5.10.0/zb_pap_apply_stats

tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.scope_re_rolled_1000_points","fallback":"Scope re-rolled! (-1000 points)","color":"aqua"}]

tag @s add mgs.pap_owner
scoreboard players operation @s mgs.zb.pap_s = #pap_sel mgs.data
execute store result score @s mgs.zb.pap_mid run scoreboard players get @n[tag=bs.interaction.target] mgs.zb.pap.id
execute as @n[tag=bs.interaction.target] at @s run function mgs:v5.10.0/zombies/pap/anim/start with storage mgs:temp _pap
tag @s remove mgs.pap_owner

