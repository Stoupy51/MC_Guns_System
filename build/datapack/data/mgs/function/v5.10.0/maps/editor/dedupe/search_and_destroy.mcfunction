
#> mgs:v5.10.0/maps/editor/dedupe/search_and_destroy
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/remove_duplicates [ at @s ]
#

execute if entity @s[tag=mgs.ed_dup] run return 0
tag @s add mgs.ed_keep
execute unless entity @e[type=minecraft:marker,tag=mgs.element.search_and_destroy,tag=!mgs.ed_keep,distance=..0.01] run return 0
function mgs:v5.10.0/maps/editor/dedupe_read
execute as @e[type=minecraft:marker,tag=mgs.element.search_and_destroy,tag=!mgs.ed_keep,distance=..0.01] run function mgs:v5.10.0/maps/editor/dedupe_same

