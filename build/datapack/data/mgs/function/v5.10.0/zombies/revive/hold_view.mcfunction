
#> mgs:v5.10.0/zombies/revive/hold_view
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:enchantment/hold_view
#

scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.downed_id
execute as @a[tag=mgs.downed_spectator,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] run ride @s mount @n[tag=mgs.downed_cam,predicate=mgs:v5.10.0/zombies/revive/downed_id_match]

