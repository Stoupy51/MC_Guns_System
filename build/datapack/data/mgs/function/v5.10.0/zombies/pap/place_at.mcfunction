
#> mgs:v5.10.0/zombies/pap/place_at
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/setup_iter with storage mgs:temp _pap_place
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			rotation (unknown)
#

$summon minecraft:interaction $(x) $(y) $(z) {width:0f,height:0f,Rotation:$(rotation),Tags:["mgs.pap_machine","mgs.has_hitboxes","mgs.zombies_entity","mgs.pap_new"]}

