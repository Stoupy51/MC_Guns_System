
#> mgs:v5.10.0/zombies/barricades/find_repairer
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/barricades/destroyed_tick with storage mgs:temp _brptick
#
# @args		radius (unknown)
#

# Run as the barricade display; $(radius) is the sphere radius. Picks the nearest sneaking in-game player.
scoreboard players set #barricade_found_repairer mgs.data 0
$execute as @a[scores={mgs.zb.in_game=1},predicate=mgs:v5.10.0/is_sneaking,distance=..$(radius),tag=!mgs.barricade_repairing,limit=1,sort=nearest] run function mgs:v5.10.0/zombies/barricades/start_repairing_player
execute if score #barricade_found_repairer mgs.data matches 1 run scoreboard players set @s mgs.zb.barricade.rp_timer 30

