
#> mgs:v5.10.0/zombies/whos_who/back_to_body
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/on_down
#			mgs:v5.10.0/zombies/revive/full_death
#

scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.downed_id

# Already behind the body: the fall is for a camera that leaves the player's eyes.
scoreboard players set @e[tag=mgs.downed_cam,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] mgs.data 11
execute at @n[tag=mgs.downed_mannequin,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] run tp @s ~ ~ ~
execute at @s run function mgs:v5.10.0/zombies/revive/lie_down
title @s subtitle [{"translate":"mgs.back_in_your_body_you_can_be_revived","fallback":"Back in your body! You can be revived.","color":"gray"}]

