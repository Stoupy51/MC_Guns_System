
#> mgs:v5.10.0/zombies/revive/solo_qr_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/check_solo_qr
#

execute if score @s mgs.zb.qr_uses matches 3.. run return 0

# #zb_reviving 2 skips the decay logic.
scoreboard players set #zb_reviving mgs.data 2

execute if score @s mgs.zb.revive_p matches 0 run title @s subtitle {"translate":"mgs.you_are_down_quick_revive_gets_you_back_up","fallback":"You are down! Quick Revive gets you back up.","color":"gray"}
scoreboard players operation @s mgs.zb.revive_p += #tick_delta mgs.data

scoreboard players operation #rv_solo mgs.data = @s mgs.zb.revive_p
scoreboard players operation #gauge mgs.data = #rv_solo mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #200 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
data modify storage smithed.actionbar:input message set value {json:["⚡  ",{"translate":"mgs.quick_revive_2","fallback":"Quick Revive  ","color":"aqua"},{"storage":"mgs:temp","nbt":"gauge.text","interpret":true,"color":"aqua"}],priority:"override",freeze:2}
function #smithed.actionbar:message

execute if score @s mgs.zb.revive_p matches 200.. run function mgs:v5.10.0/zombies/revive/solo_qr_complete

