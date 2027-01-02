
#> mgs:v5.10.0/maps/editor/name/player_spawn_zb_apply
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/name/player_spawn_zb with storage mgs:temp _ed_name
#
# @args		group (unknown)
#

$data modify entity @s data.name set value "Player Spawn $(group)"
data modify entity @s CustomName set from entity @s data.name

