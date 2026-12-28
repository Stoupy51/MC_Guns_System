
#> mgs:v5.8.1/missions/track_enemy
#
# @within	mgs:v5.8.1/dialog/close_then
#			mgs:v5.8.1/missions/spawn_all_enemies [ as @e[tag=mgs.mission_enemy] & at @s ]
#

tag @s add mgs.tracked
execute summon minecraft:text_display run function mgs:v5.8.1/missions/store_uuid
tag @s remove mgs.tracked

