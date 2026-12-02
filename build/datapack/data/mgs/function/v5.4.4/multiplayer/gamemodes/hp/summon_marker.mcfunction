
#> mgs:v5.4.4/multiplayer/gamemodes/hp/summon_marker
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/multiplayer/gamemodes/hp/load_zone with storage mgs:temp _hp_pos
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			label (unknown)
#

$summon minecraft:marker $(x) $(y) $(z) {Tags:["mgs.hp_marker","mgs.multiplayer_entity"]}
$summon minecraft:armor_stand $(x) $(y) $(z) {Tags:["mgs.hp_waypoint","mgs.multiplayer_entity"],Invisible:true,Marker:true,NoGravity:true,Invulnerable:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}]}
execute as @n[type=minecraft:armor_stand,tag=mgs.hp_waypoint] run waypoint modify @s color light_purple
$summon minecraft:text_display $(x) $(y) $(z) {Tags:["mgs.hp_label","mgs.multiplayer_entity","mgs.hp_$(label)"],billboard:"vertical",text:{"text":"$(label)","color":"dark_purple","bold":true},transformation:{translation:[0.0f,2.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[3.0f,3.0f,3.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},shadow:true,see_through:true}

