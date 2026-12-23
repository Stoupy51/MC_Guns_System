
#> mgs:v5.4.5/progression/apply_bar
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/progression/mp/refresh_bar with storage mgs:temp _xp
#			mgs:v5.4.5/progression/zb/refresh_bar with storage mgs:temp _xp
#
# @args		points (unknown)
#			level (unknown)
#

execute unless score @s mgs.vanilla.level matches 0.. store result score @s mgs.vanilla.points run xp query @s points
execute unless score @s mgs.vanilla.level matches 0.. store result score @s mgs.vanilla.level run xp query @s levels

xp set @s 130 levels
$xp set @s $(points) points
$xp set @s $(level) levels

