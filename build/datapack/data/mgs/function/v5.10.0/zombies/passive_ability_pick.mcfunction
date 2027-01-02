
#> mgs:v5.10.0/zombies/passive_ability_pick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute unless data storage mgs:zombies game{variant:"zonweeb"} run return fail
execute unless score @s mgs.zb.in_game matches 1 run return fail
execute if score @s mgs.player.config matches 6 if score @s mgs.zb.passive matches 1.. unless data storage mgs:zombies game{state:"preparing"} run return run function mgs:v5.10.0/zombies/passive_ability_final
execute if score @s mgs.player.config matches 6 run scoreboard players set @s mgs.zb.passive 1
execute if score @s mgs.player.config matches 7 if score @s mgs.zb.passive matches 1.. unless data storage mgs:zombies game{state:"preparing"} run return run function mgs:v5.10.0/zombies/passive_ability_final
execute if score @s mgs.player.config matches 7 run scoreboard players set @s mgs.zb.passive 2
execute if score @s mgs.player.config matches 8 if score @s mgs.zb.ability matches 1.. unless data storage mgs:zombies game{state:"preparing"} run return run function mgs:v5.10.0/zombies/passive_ability_final
execute if score @s mgs.player.config matches 8 run scoreboard players set @s mgs.zb.ability 1
execute if score @s mgs.player.config matches 9 if score @s mgs.zb.ability matches 1.. unless data storage mgs:zombies game{state:"preparing"} run return run function mgs:v5.10.0/zombies/passive_ability_final
execute if score @s mgs.player.config matches 9 run scoreboard players set @s mgs.zb.ability 2

# The menu stays up until both are picked.
execute if score @s mgs.zb.passive matches 1.. if score @s mgs.zb.ability matches 1.. run return run function mgs:v5.10.0/zombies/passive_ability_done
function mgs:v5.10.0/zombies/passive_ability_menu

