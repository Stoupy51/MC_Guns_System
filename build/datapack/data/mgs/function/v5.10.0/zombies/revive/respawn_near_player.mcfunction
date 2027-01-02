
#> mgs:v5.10.0/zombies/revive/respawn_near_player
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/body_missing
#			mgs:v5.10.0/zombies/revive/revive_complete
#			mgs:v5.10.0/zombies/revive/do_round_respawn
#			mgs:v5.10.0/zombies/revive/void_revive_whos_who
#			mgs:v5.10.0/zombies/revive/void_revive_solo_qr
#

# The player is excluded from the teammates they join.
tag @s add mgs.spawn_pending
execute store result storage mgs:temp _body.x int 1 run scoreboard players get @s mgs.mp.bx
execute store result storage mgs:temp _body.y int 1 run scoreboard players get @s mgs.mp.by
execute store result storage mgs:temp _body.z int 1 run scoreboard players get @s mgs.mp.bz
scoreboard players set #respawn_done mgs.data 0
execute at @s run function mgs:v5.10.0/zombies/revive/respawn_at_body with storage mgs:temp _body
tag @s remove mgs.spawn_pending
execute if score #respawn_done mgs.data matches 0 run function mgs:v5.10.0/zombies/revive/respawn_at_random_spawn

