
#> mgs:v5.10.0/zombies/powerups/queue_refill
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/start_round
#			mgs:v5.10.0/zombies/powerups/queue_draw
#

data modify storage mgs:data _pu_queue set value []

data modify storage mgs:data _pu_queue append value 1
data modify storage mgs:data _pu_queue append value 2
data modify storage mgs:data _pu_queue append value 3
data modify storage mgs:data _pu_queue append value 4
data modify storage mgs:data _pu_queue append value 5

execute if score #zb_round mgs.data matches 6.. store result score #pu_rare_roll_6 mgs.data run random value 1..100
execute if score #zb_round mgs.data matches 6.. store result score #pu_rare_roll_7 mgs.data run random value 1..100
execute if score #zb_round mgs.data matches 6.. store result score #pu_rare_roll_8 mgs.data run random value 1..100
execute if score #zb_round mgs.data matches 6.. store result score #pu_rare_roll_9 mgs.data run random value 1..100
execute if score #zb_round mgs.data matches 6.. store result score #pu_rare_roll_10 mgs.data run random value 1..100
execute if score #zb_round mgs.data matches 6.. store result score #pu_rare_roll_11 mgs.data run random value 1..100

# No Random Perk on a map without a perk to give (see activate/random_perk).
execute unless data storage mgs:zombies game.map.perks[0] unless data storage mgs:zombies game.map.wunderfizz[{all_perks:1b}] run scoreboard players set #pu_rare_roll_7 mgs.data 0

execute if score #zb_round mgs.data matches 6.. if score #pu_rare_roll_6 mgs.data matches 1..25 run data modify storage mgs:data _pu_queue append value 6
execute if score #zb_round mgs.data matches 6.. if score #pu_rare_roll_7 mgs.data matches 1..25 run data modify storage mgs:data _pu_queue append value 7
execute if score #zb_round mgs.data matches 6.. if score #pu_rare_roll_8 mgs.data matches 1..25 run data modify storage mgs:data _pu_queue append value 8
execute if score #zb_round mgs.data matches 6.. if score #pu_rare_roll_9 mgs.data matches 1..25 run data modify storage mgs:data _pu_queue append value 9
execute if score #zb_round mgs.data matches 6.. if score #pu_rare_roll_10 mgs.data matches 1..25 run data modify storage mgs:data _pu_queue append value 10
execute if score #zb_round mgs.data matches 6.. if score #pu_rare_roll_11 mgs.data matches 1..25 run data modify storage mgs:data _pu_queue append value 11

