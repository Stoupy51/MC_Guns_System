
#> mgs:v5.10.0/multiplayer/gamemodes/hp/summon_marker
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/hp/load_zone with storage mgs:temp _hp_pos
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			dot (unknown)
#			label (unknown)
#

$summon minecraft:marker $(x) $(y) $(z) {Tags:["mgs.hp_marker","mgs.multiplayer_entity"]}
$summon minecraft:armor_stand $(x) $(y) $(z) {Tags:["mgs.hp_label","mgs.zone_waypoint","mgs.multiplayer_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}],locator_bar_icon:{style:"$(dot)",color:16777215}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.hp_label","mgs.zone_paint","mgs.zone_square","mgs.multiplayer_entity"],text:{"text":"D","font":"mgs:zones","color":"#FFFFFF"},background:0,brightness:{sky:15,block:15},view_range:3.0f,transformation:{translation:[0.0f,0.03f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.78125f,0.78125f,1.0f]}}
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.hp_label","mgs.zone_paint","mgs.multiplayer_entity"],billboard:"center",text:{"text":"$(label)","font":"mgs:zone_badges","color":"#FFFFFF"},background:0,brightness:{sky:15,block:15},see_through:true,view_range:3.0f,transformation:{translation:[0.0f,2.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[3.0f,3.0f,3.0f]}}

