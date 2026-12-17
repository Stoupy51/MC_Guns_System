
#> mgs:v5.4.5/zombies/on_rejoin
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.4.5/player/tick
#			mgs:v5.4.5/dialog/close_then
#

tag @s remove mgs.zb_in_pap_room

scoreboard players set @s mgs.zb.rejoins 0
execute unless score @s mgs.zb.run matches 1.. run return 0

execute unless score @s mgs.zb.run = #zb_run mgs.data run return run function mgs:v5.4.5/zombies/clear_stale_player
execute if data storage mgs:zombies game{state:"lobby"} run return run function mgs:v5.4.5/zombies/clear_stale_player
execute if data storage mgs:zombies game{state:"active"} run function mgs:v5.4.5/zombies/rejoin

