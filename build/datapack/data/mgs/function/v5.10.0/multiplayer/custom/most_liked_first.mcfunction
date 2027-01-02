
#> mgs:v5.10.0/multiplayer/custom/most_liked_first
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/marketplace/browse_likes
#

data modify storage mgs:temp _rows[].favorite set value 0b
scoreboard players set #most_likes mgs.data 0
data modify storage mgs:temp _likes set value []
data modify storage mgs:temp _likes append from storage mgs:temp _rows[].likes
execute if data storage mgs:temp _likes[0] run function mgs:v5.10.0/multiplayer/custom/read_most_likes
execute if score #most_likes mgs.data matches 1.. run function mgs:v5.10.0/multiplayer/custom/next_most_liked

