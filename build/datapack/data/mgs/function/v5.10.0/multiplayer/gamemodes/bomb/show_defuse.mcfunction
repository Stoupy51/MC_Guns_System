
#> mgs:v5.10.0/multiplayer/gamemodes/bomb/show_defuse
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/try_defuse
#			mgs:v5.10.0/multiplayer/gamemodes/demo/show_defuse [ as @a[tag=mgs.demo_defuser] ]
#

data modify storage smithed.actionbar:input message set value {json:["💣  ",{"translate":"mgs.defusing","fallback":"Defusing  ","color":"aqua"},{"storage":"mgs:temp","nbt":"gauge.text","interpret":true,"color":"aqua"}],priority:"conditional",freeze:3}
function #smithed.actionbar:message

