
#> mgs:v5.10.0/zombies/waypoints/pack_a_punch
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/setup_iter [ at @n[tag=mgs.pap_new] ]
#			mgs:v5.10.0/zombies/power/turn_on [ at @s ]
#

summon minecraft:armor_stand ~ ~ ~ {Tags:["mgs.pack_a_punch_waypoint","mgs.zombies_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}],locator_bar_icon:{style:"mgs:pack_a_punch",color:16777215}}

