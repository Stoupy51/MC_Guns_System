
#> mgs:v5.10.0/zombies/show_paused
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/suspended_tick [ as @a[scores={mgs.zb.in_game=1}] ]
#

data modify storage smithed.actionbar:input message set value {json:["⏸  ",{"translate":"mgs.paused","fallback":"PAUSED","color":"aqua","bold":true},[{"text":", ","color":"gray"}, {"translate":"mgs.resuming_in","fallback":"resuming in "}],{"score":{"name":"#zb_resume_left","objective":"mgs.data"},"color":"white"}],priority:"notification",freeze:2}
function #smithed.actionbar:message

