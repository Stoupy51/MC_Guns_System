
#> mgs:v5.10.0/multiplayer/custom/list_row
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/list_iter
#

execute store result score #entry_owner mgs.data run data get storage mgs:temp _card.owner_pid
execute if score #list_own mgs.data matches 1 unless score #entry_owner mgs.data = @s mgs.mp.pid run return 0
execute if score #list_own mgs.data matches 0 unless data storage mgs:temp _card{public:1b} run return 0
data modify storage mgs:temp _target.id set from storage mgs:temp _card.id
function mgs:v5.10.0/multiplayer/custom/read_reactions with storage mgs:temp _target
execute if score #list_favorites mgs.data matches 1 if score #is_fav mgs.data matches 0 run return 0

execute store result score #id4 mgs.data run data get storage mgs:temp _card.id
execute store result storage mgs:temp _id4 int 1 run scoreboard players add #id4 mgs.data 10000
data modify storage mgs:temp _card.id4 set string storage mgs:temp _id4 1
function mgs:v5.10.0/multiplayer/custom/list_button with storage mgs:temp _card
execute if score #is_fav mgs.data matches 1 run data modify storage mgs:temp _rows[-1] merge value {favorite:1b}
execute if score #is_fav mgs.data matches 1 run data modify storage mgs:temp _rows[-1].label[-2] set value " ⭐"
execute unless data storage mgs:temp _card{public:1b} run data modify storage mgs:temp _rows[-1].label[-1] set value " 🔒"

