
#> mgs:v5.10.0/zombies/revive/spend_solo_qr
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/solo_qr_complete
#			mgs:v5.10.0/zombies/revive/void_revive_solo_qr
#

scoreboard players add @s mgs.zb.qr_uses 1
tag @s remove mgs.perk.quick_revive
scoreboard players set @s mgs.zb.perk.quick_revive 0
execute if score @s mgs.zb.qr_uses matches 3.. run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.quick_revive_exhausted_3_3_no_more_self_revives_this_game","fallback":"Quick Revive exhausted! (3/3) No more self-revives this game.","color":"dark_red"}]
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],[{"translate":"mgs.quick_revive_used","fallback":"Quick Revive used","color":"gray"}, "! ("],{"score":{"name":"@s","objective":"mgs.zb.qr_uses"},"color":"gray"},[{"text":"/3) ","color":"gray"}, {"translate":"mgs.rebuy_for_another_self_revive","fallback":"Rebuy for another self-revive."}]]

