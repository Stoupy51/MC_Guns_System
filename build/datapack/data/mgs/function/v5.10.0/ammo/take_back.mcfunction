
#> mgs:v5.10.0/ammo/take_back
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/ammo/copy_data with storage mgs:gun all.stats
#
# @args		weapon_id (unknown)
#

$execute store result score @s mgs.left_bullets run data get storage mgs:data put_away[{id:$(weapon_id)}].left


$execute store result score #count mgs.data run data get storage mgs:data put_away[{id:$(weapon_id)}].bullets
$data remove storage mgs:data put_away[{id:$(weapon_id)}]

