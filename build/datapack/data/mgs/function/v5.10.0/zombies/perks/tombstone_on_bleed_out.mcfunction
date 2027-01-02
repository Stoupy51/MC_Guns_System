
#> mgs:v5.10.0/zombies/perks/tombstone_on_bleed_out
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/stay_down
#

execute unless entity @e[tag=mgs.tombstone,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] run return 0
execute store result storage mgs:temp _ts_id.id int 1 run scoreboard players get @s mgs.zb.downed_id
# The bullets of the held gun live in the scores, which the pistol of the respawn takes over.
function mgs:v5.10.0/ammo/update_old_weapon
function mgs:v5.10.0/zombies/perks/tombstone_snapshot_inv with storage mgs:temp _ts_id

