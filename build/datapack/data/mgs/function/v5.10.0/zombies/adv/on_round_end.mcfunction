
#> mgs:v5.10.0/zombies/adv/on_round_end
#
# @within	#mgs:zombies/on_round_end
#			mgs:v5.10.0/dialog/close_then
#

execute store result score #adv_round mgs.data run data get storage mgs:zombies game.round
execute as @a[scores={mgs.zb.in_game=1}] run scoreboard players operation @s mgs.adv.zb.best_round > #adv_round mgs.data
execute as @a[scores={mgs.zb.in_game=1}] run function mgs:v5.10.0/progression/adv/zb/best_round/check

# Solo run: exactly one player, deep enough to count.
execute store result score #adv_roster mgs.data if entity @a[scores={mgs.zb.in_game=1}]
execute if score #adv_roster mgs.data matches 1 if score #adv_round mgs.data matches 20.. as @a[scores={mgs.zb.in_game=1}] run advancement grant @s only mgs:challenges/zb/solo_run

