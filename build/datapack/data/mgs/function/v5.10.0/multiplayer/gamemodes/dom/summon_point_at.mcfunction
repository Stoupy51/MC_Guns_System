
#> mgs:v5.10.0/multiplayer/gamemodes/dom/summon_point_at
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/summon_point with storage mgs:temp _dom_pos
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			label (unknown)
#			dot (unknown)
#

$summon minecraft:marker $(x) $(y) $(z) {Tags:["mgs.dom_point","mgs.multiplayer_entity","mgs.dom_label_$(label)"],data:{label:"$(label)"}}
$summon minecraft:armor_stand $(x) $(y) $(z) {Tags:["mgs.dom_label","mgs.zone_waypoint","mgs.multiplayer_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}],locator_bar_icon:{style:"$(dot)",color:16777215}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.dom_label","mgs.zone_paint","mgs.zone_ring","mgs.multiplayer_entity"],text:{"text":"A","font":"mgs:zones","color":"#FFFFFF"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.03f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5625f,1.5625f,1.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.dom_label","mgs.zone_paint","mgs.zone_dashes","mgs.multiplayer_entity"],text:{"text":"B","font":"mgs:zones","color":"#FFFFFF"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.045f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5625f,1.5625f,1.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.dom_label","mgs.zone_paint","mgs.multiplayer_entity"],billboard:"center",text:{"text":"$(label)","font":"mgs:zone_badges","color":"#FFFFFF"},background:0,brightness:{sky:15,block:15},see_through:true,view_range:3.0f,transformation:{translation:[0.0f,2.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[3.0f,3.0f,3.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.dom_label","mgs.zone_disc","mgs.multiplayer_entity"],text:{"text":"C","font":"mgs:zones","color":"#FF3B3B"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.06f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.0f,0.0f,1.0f]}}

