
#> mgs:v5.10.0/maps/editor/create_apply
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/maps/editor/create/multiplayer {mode:\"multiplayer\",id:\"$(id)\",name:\"$(name)\",description:\"$(description)\",dimension:\"$(dimension)\",x:$(x),y:$(y),z:$(z),time:\"$(time)\"}
#			string in mgs:v5.10.0/maps/editor/create/zombies {mode:\"zombies\",id:\"$(id)\",name:\"$(name)\",description:\"$(description)\",dimension:\"$(dimension)\",x:$(x),y:$(y),z:$(z),time:\"$(time)\"}
#			string in mgs:v5.10.0/maps/editor/create/missions {mode:\"missions\",id:\"$(id)\",name:\"$(name)\",description:\"$(description)\",dimension:\"$(dimension)\",x:$(x),y:$(y),z:$(z),time:\"$(time)\"}
#
# @args		mode (string)
#			id (string)
#			name (string)
#			description (string)
#			dimension (string)
#			x (unknown)
#			y (unknown)
#			z (unknown)
#			time (string)
#

$data modify storage mgs:temp _new_map set value {mode:"$(mode)",id:"$(id)",map:{name:"$(name)",description:"$(description)",dimension:"$(dimension)",base_coordinates:[$(x),$(y),$(z)],time:"$(time)",start_commands:[],respawn_commands:[]}}
data remove storage mgs:temp _new_map.map{time:"unchanged"}.time
function mgs:v5.10.0/maps/editor/add with storage mgs:temp _new_map

