
#> mgs:v5.10.0/ammo/put_away
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/ammo/update_old_weapon with storage mgs:temp _away
#
# @args		weapon_id (unknown)
#			bullets (unknown)
#

$data remove storage mgs:data put_away[{id:$(weapon_id)}]
$data modify storage mgs:data put_away append value {id:$(weapon_id),bullets:$(bullets)}
execute if data storage mgs:data put_away[64] run data remove storage mgs:data put_away[0]

$execute store result storage mgs:data put_away[{id:$(weapon_id)}].left int 1 run scoreboard players get @s mgs.left_bullets

