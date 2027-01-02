
#> mgs:v5.10.0/grenade/carry
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/follow_entity with storage mgs:temp _stuck_at [ as @e[scores={mgs.stuck_id=1..},tag=!mgs.grenade] & at @s ]
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#

$tp @e[type=item_display,tag=mgs.tp_me] ~$(x) ~$(y) ~$(z)

