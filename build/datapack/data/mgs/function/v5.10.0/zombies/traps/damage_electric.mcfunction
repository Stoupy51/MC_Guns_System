
#> mgs:v5.10.0/zombies/traps/damage_electric
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/traps/active_tick with storage mgs:temp _trap_tick
#
# @args		rx (int)
#			ry (int)
#			rz (int)
#			sx (int)
#			sy (int)
#			sz (int)
#

# 1000% of each zombie's max health.
data modify storage mgs:temp _trap_dmg.type set value "minecraft:lightning_bolt"
$execute positioned ~-$(rx) ~-$(ry) ~-$(rz) as @e[tag=mgs.zombie_round,dx=$(sx),dy=$(sy),dz=$(sz)] run function mgs:v5.10.0/zombies/traps/kill_zombie

# Players inside take 5 electric damage, unless they own PhD Flopper.
$execute positioned ~-$(rx) ~-$(ry) ~-$(rz) as @a[scores={mgs.zb.in_game=1,mgs.special.phd_flopper=0},gamemode=!creative,gamemode=!spectator,dx=$(sx),dy=$(sy),dz=$(sz)] run function mgs:v5.10.0/zombies/hurt_player/take {amount:5,source:"minecraft:lightning_bolt"}

