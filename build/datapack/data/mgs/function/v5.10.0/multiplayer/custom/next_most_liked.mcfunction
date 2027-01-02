
#> mgs:v5.10.0/multiplayer/custom/next_most_liked
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/most_liked_first
#			mgs:v5.10.0/multiplayer/custom/next_most_liked
#

execute store result storage mgs:temp _sort.likes int 1 run scoreboard players get #most_likes mgs.data
function mgs:v5.10.0/multiplayer/custom/take_liked with storage mgs:temp _sort
scoreboard players remove #most_likes mgs.data 1
execute if score #most_likes mgs.data matches 1.. run function mgs:v5.10.0/multiplayer/custom/next_most_liked

