
#> mgs:v5.10.0/zombies/end_prep
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/preload_complete 200t [ scheduled ]
#

execute unless score #in_zombies_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"zombies",fn:"mgs:v5.10.0/zombies/end_prep"}


execute unless data storage mgs:zombies game{state:"preparing"} run return fail
data modify storage mgs:zombies game.state set value "active"
execute as @a[scores={mgs.zb.in_game=1}] run attribute @s minecraft:movement_speed base reset
execute as @a[scores={mgs.zb.in_game=1}] run attribute @s minecraft:jump_strength base reset
effect clear @a[scores={mgs.zb.in_game=1}] darkness
effect clear @a[scores={mgs.zb.in_game=1}] blindness
effect clear @a[scores={mgs.zb.in_game=1}] night_vision

function mgs:v5.10.0/zombies/start_round

# The state is now active and chunks had time to load.
function mgs:v5.10.0/shared/maps/call_script_at_base {mode:"zombies",script:"start"}

execute as @a run function mgs:v5.10.0/lobby/watch/zombies/invite

