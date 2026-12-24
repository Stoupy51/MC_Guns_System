
#> mgs:v5.4.5/zombies/show_frozen
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/freeze_tick [ as @a[scores={mgs.zb.in_game=1}] ]
#

data modify storage smithed.actionbar:input message set value {json:["⏸  ",{"translate":"mgs.game_frozen","fallback":"GAME FROZEN","color":"aqua","bold":true}],priority:"notification",freeze:25}
function #smithed.actionbar:message

