
#> mgs:v5.10.0/zombies/waypoints/power
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/power/place_at
#

summon minecraft:armor_stand ~ ~ ~ {Tags:["mgs.power_waypoint","mgs.zombies_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}],locator_bar_icon:{style:"mgs:power",color:16777215}}

