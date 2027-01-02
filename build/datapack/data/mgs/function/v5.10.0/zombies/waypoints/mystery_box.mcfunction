
#> mgs:v5.10.0/zombies/waypoints/mystery_box
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/sync_presence_display [ at @n[tag=mgs.mystery_box_active] ]
#			mgs:v5.10.0/zombies/mystery_box/move_anim_land [ at @n[tag=mgs.mystery_box_active] ]
#

kill @e[type=minecraft:armor_stand,tag=mgs.mystery_box_waypoint]

summon minecraft:armor_stand ~ ~ ~ {Tags:["mgs.mystery_box_waypoint","mgs.zombies_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,attributes:[{id:"minecraft:waypoint_transmit_range",base:512.0}],locator_bar_icon:{style:"mgs:mystery_box",color:16777215}}

