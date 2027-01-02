
#> mgs:v5.10.0/player/fx_after_death
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

function mgs:v5.10.0/player/fx_reset
scoreboard players set @s mgs.fx_deaths 0

