
#> mgs:v5.10.0/zombies/revive/give_hold_view
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/spawn_downed_body
#

item replace entity @n[tag=mgs.downed_new] weapon.mainhand with minecraft:stone[item_model="minecraft:air",enchantments={"mgs:hold_view":1}]

