
#> mgs:v5.5.0/zombies/mystery_box/show_result_one
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/zombies/mystery_box/spin_tick_one
#

execute if score @s mgs.mb.willmove matches 1 run return run function mgs:v5.5.0/zombies/mystery_box/show_bear_result

# The result is picked and re-rolled as the buyer.
scoreboard players operation #this_box mgs.data = @s mgs.mb.box
scoreboard players operation #this_buyer mgs.data = @s mgs.mb.buyer
data remove storage mgs:zombies mystery_box.result
scoreboard players set #mb_owned mgs.data 0
execute as @a[scores={mgs.zb.in_game=1}] if score @s mgs.mb.pid = #this_buyer mgs.data run function mgs:v5.5.0/zombies/mystery_box/pick_for_buyer

# Everything owned or an empty pool: refund and cancel.
execute if score #mb_owned mgs.data matches 1 run function mgs:v5.5.0/zombies/mystery_box/result_all_owned
execute if score #mb_owned mgs.data matches 1 run return run function mgs:v5.5.0/zombies/mystery_box/reset_one

# The result is baked onto the display for the collect.
execute if data storage mgs:zombies mystery_box.result.weapon_id run function mgs:v5.5.0/zombies/mystery_box/show_result_weapon_one with storage mgs:zombies mystery_box.result
execute unless data storage mgs:zombies mystery_box.result.weapon_id run data modify entity @s item set from storage mgs:zombies mystery_box.result.display_item
execute if data storage mgs:zombies mystery_box.result.dual_wield run function mgs:v5.5.0/zombies/mystery_box/show_pair with storage mgs:zombies mystery_box.result
data modify entity @s item.components."minecraft:custom_data".mgs.mb_result set from storage mgs:zombies mystery_box.result

# Sinks back into the box over 7.5 s (150 ticks).
function mgs:v5.5.0/zombies/mystery_box/display_result

execute as @a[scores={mgs.zb.in_game=1}] if score @s mgs.mb.pid = #this_buyer mgs.data run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.mystery_box_result_ready","fallback":"Mystery Box result ready! ","color":"light_purple"},{"translate":"mgs.right_click_to_collect","fallback":"Right-click to collect!","color":"green","bold":true}]

