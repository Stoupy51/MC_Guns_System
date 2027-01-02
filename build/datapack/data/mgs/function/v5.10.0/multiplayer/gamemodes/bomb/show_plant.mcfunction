
#> mgs:v5.10.0/multiplayer/gamemodes/bomb/show_plant
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/try_plant
#			mgs:v5.10.0/multiplayer/gamemodes/demo/show_plant [ as @a[tag=mgs.demo_atk,predicate=mgs:v5.10.0/is_sneaking,gamemode=!spectator,distance=..3.0] ]
#

data modify storage smithed.actionbar:input message set value {json:["💣  ",{"translate":"mgs.planting","fallback":"Planting  ","color":"gold"},{"storage":"mgs:temp","nbt":"gauge.text","interpret":true,"color":"gold"}],priority:"conditional",freeze:3}
function #smithed.actionbar:message

