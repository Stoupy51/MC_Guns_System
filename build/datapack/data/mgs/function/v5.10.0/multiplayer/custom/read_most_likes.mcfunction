
#> mgs:v5.10.0/multiplayer/custom/read_most_likes
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/most_liked_first
#			mgs:v5.10.0/multiplayer/custom/read_most_likes
#

execute store result score #likes mgs.data run data get storage mgs:temp _likes[0]
scoreboard players operation #most_likes mgs.data > #likes mgs.data
data remove storage mgs:temp _likes[0]
execute if data storage mgs:temp _likes[0] run function mgs:v5.10.0/multiplayer/custom/read_most_likes

