
#> mgs:v5.5.0/multiplayer/gamemodes/demo/summon_obj_at
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/multiplayer/gamemodes/demo/summon_obj with storage mgs:temp _demo_pos
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			label (unknown)
#			dot (unknown)
#

$summon minecraft:marker $(x) $(y) $(z) {Tags:["mgs.demo_obj","mgs.multiplayer_entity","mgs.demo_site_$(label)"],data:{label:"$(label)"}}
$summon minecraft:armor_stand $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_waypoint","mgs.multiplayer_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}],locator_bar_icon:{style:"$(dot)",color:16755200}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_paint","mgs.zone_ring","mgs.multiplayer_entity"],text:{"text":"A","font":"mgs:zones","color":"#FFAA00"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.03f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.9375f,0.9375f,1.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_paint","mgs.zone_dashes","mgs.multiplayer_entity"],text:{"text":"B","font":"mgs:zones","color":"#FFAA00"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.045f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.9375f,0.9375f,1.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.demo_label","mgs.zone_paint","mgs.multiplayer_entity"],billboard:"center",text:{"text":"$(label)","font":"mgs:zone_badges","color":"#FFAA00"},background:0,brightness:{sky:15,block:15},see_through:true,view_range:3.0f,transformation:{translation:[0.0f,2.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[3.0f,3.0f,3.0f]}}
$execute positioned $(x) $(y) $(z) run setblock ~ ~ ~ chest
$execute positioned $(x) $(y) $(z) run setblock ~ ~1 ~ barrier

