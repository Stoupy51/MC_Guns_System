
#> mgs:v5.10.0/zombies/mystery_box/pick_for_buyer
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/show_result_one [ as @a[scores={mgs.zb.in_game=1}] ]
#

function mgs:v5.10.0/zombies/mystery_box/weigh_ray_gun
function mgs:v5.10.0/zombies/mystery_box/pick_random_result
scoreboard players set #mb_reroll mgs.data 0
function mgs:v5.10.0/zombies/mystery_box/reroll_owned
# No result (empty pool, or everything owned after the re-rolls) counts as owned, so the buyer is refunded.
execute unless data storage mgs:zombies mystery_box.result.weapon_id run scoreboard players set #mb_owned mgs.data 1

scoreboard players add #mb_dry_ray_gun mgs.data 1
execute if data storage mgs:zombies mystery_box.result{weapon_id:"ray_gun"} run scoreboard players set #mb_dry_ray_gun mgs.data 0

