
#> mgs:v5.6.0/zombies/mystery_box/summon_presence
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/mystery_box/sync_presence_display {extra_tags:""} [ as @n[tag=mgs.mystery_box_active] & at @s & positioned ~ ~-0.9 ~ ]
#			mgs:v5.6.0/zombies/mystery_box/fire_sale_start {extra_tags:',"mgs.mb_temp"'} [ as @e[tag=...] & at @s & positioned ~ ~-0.9 ~ ]
#			mgs:v5.6.0/zombies/mystery_box/move_anim_transition {extra_tags:""} [ as @n[tag=mgs.mystery_box_active] & at @s & positioned ~ ~-0.9 ~ ]
#			mgs:v5.6.0/zombies/mystery_box/move_into_sale_box {extra_tags:',"mgs.mb_temp"'} [ as @e[tag=mgs.mystery_box_pos] & at @s & positioned ~ ~-0.9 ~ ]
#
# @args		extra_tags (string)
#

$function mgs:v5.6.0/zombies/mystery_box/summon_part {tags:["mgs.mb_presence","mgs.mb_base","mgs.zombies_entity","mgs.mb_part_new"$(extra_tags)],model:"mgs:mystery_box_base"}
$function mgs:v5.6.0/zombies/mystery_box/summon_part {tags:["mgs.mb_presence","mgs.mb_lid","mgs.zombies_entity","mgs.mb_part_new"$(extra_tags)],model:"mgs:mystery_box_lid"}
$function mgs:v5.6.0/zombies/mystery_box/summon_part {tags:["mgs.mb_presence","mgs.mb_beam","mgs.zombies_entity","mgs.mb_part_new"$(extra_tags)],model:"mgs:mystery_box_beam"}
execute as @n[tag=mgs.mb_beam] run function mgs:v5.6.0/zombies/mystery_box/raise_beam

