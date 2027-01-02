
#> mgs:v5.10.0/multiplayer/gamemodes/demo/summon_obj_at
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/demo/summon_obj with storage mgs:temp _demo_pos
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			label (unknown)
#			dot (unknown)
#			slot (unknown)
#

$summon minecraft:marker $(x) $(y) $(z) {Tags:["mgs.demo_obj","mgs.multiplayer_entity","mgs.demo_site_$(label)"],data:{label:"$(label)"}}
$summon minecraft:armor_stand $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_waypoint","mgs.multiplayer_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}],locator_bar_icon:{style:"$(dot)",color:16755200}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_paint","mgs.zone_ring","mgs.multiplayer_entity"],text:{"text":"A","font":"mgs:zones","color":"#FFAA00"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.03f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.9375f,0.9375f,1.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_paint","mgs.zone_dashes","mgs.multiplayer_entity"],text:{"text":"B","font":"mgs:zones","color":"#FFAA00"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.045f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.9375f,0.9375f,1.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_paint","mgs.multiplayer_entity"],billboard:"center",text:{"text":"$(label)","font":"mgs:zone_badges","color":"#FFAA00"},background:0,brightness:{sky:15,block:15},see_through:true,view_range:3.0f,transformation:{translation:[0.0f,2.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[3.0f,3.0f,3.0f]}}
# The record must match a saved column, or the restore would paste an older one over the map.
$execute positioned $(x) $(y) $(z) unless loaded ~ ~ ~ run return fail
$execute positioned $(x) $(y) $(z) store success storage mgs:temp _demo_pos.added byte 1 run forceload add ~ ~
data modify storage mgs:multiplayer site_backups append from storage mgs:temp _demo_pos
$execute positioned $(x) $(y) $(z) run clone ~ ~ ~ ~ ~1 ~ to minecraft:overworld $(slot) 310 1601 strict

# strict, here and on every later change: a block update would alter the neighbours of the site for good.
$execute positioned $(x) $(y) $(z) run setblock ~ ~ ~ chest strict
$execute positioned $(x) $(y) $(z) run setblock ~ ~1 ~ barrier strict

