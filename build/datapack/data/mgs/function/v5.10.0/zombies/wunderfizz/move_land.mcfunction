
#> mgs:v5.10.0/zombies/wunderfizz/move_land
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wunderfizz/move_tick
#

scoreboard players set #wf_move_timer mgs.data 0
kill @e[tag=mgs.wf_bear]
tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.der_wunderfizz_has_arrived_at_a_new_location","fallback":"Der Wunderfizz has arrived at a new location!","color":"yellow"}]
execute as @n[tag=mgs.wf_active] at @s run playsound minecraft:block.note_block.bit ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 0.6 0.9

