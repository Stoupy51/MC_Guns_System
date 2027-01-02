
#> mgs:v5.10.0/zombies/inventory/apply_slot_tag
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/inventory/give_starting_loadout {slot:"hotbar.0",group:"hotbar",index:0}
#			mgs:v5.10.0/zombies/inventory/give_starting_loadout {slot:"hotbar.1",group:"hotbar",index:1}
#			mgs:v5.10.0/zombies/inventory/give_starting_loadout {slot:"inventory.1",group:"inventory",index:1}
#			mgs:v5.10.0/zombies/inventory/give_starting_loadout {slot:"hotbar.7",group:"hotbar",index:7}
#			mgs:v5.10.0/zombies/inventory/refresh_info_item {slot:"hotbar.8",group:"hotbar",index:8}
#			mgs:v5.10.0/zombies/inventory/give_ability_item {slot:"hotbar.4",group:"hotbar",index:4}
#			mgs:v5.10.0/zombies/inventory/give_lethal_type {slot:"hotbar.7",group:"hotbar",index:7}
#			mgs:v5.10.0/zombies/inventory/give_tactical_type {slot:"hotbar.6",group:"hotbar",index:6}
#			mgs:v5.10.0/zombies/wallbuys/buy_knife {slot:"hotbar.0",group:"hotbar",index:0}
#			mgs:v5.10.0/zombies/wallbuys/buy_lethal {slot:"hotbar.7",group:"hotbar",index:7}
#			mgs:v5.10.0/zombies/wallbuys/buy_tactical {slot:"hotbar.6",group:"hotbar",index:6}
#			mgs:v5.10.0/zombies/wallbuys/buy_lethal_web {slot:"hotbar.7",group:"hotbar",index:7}
#			mgs:v5.10.0/zombies/wallbuys/give_tactical {slot:"hotbar.6",group:"hotbar",index:6}
#			mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:"hotbar.$(slot)",group:"hotbar",index:$(slot)}
#			mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:"inventory.$(slot)",group:"inventory",index:$(slot)}
#			mgs:v5.10.0/zombies/wallbuys/refill_owned {slot:"hotbar.$(slot)",group:"hotbar",index:$(slot)}
#			mgs:v5.10.0/zombies/wallbuys/refill_owned {slot:"inventory.$(slot)",group:"inventory",index:$(slot)}
#			mgs:v5.10.0/zombies/perks/apply/widows_wine {slot:"hotbar.7",group:"hotbar",index:7}
#			mgs:v5.10.0/zombies/perks/reapply/widows_wine {slot:"hotbar.7",group:"hotbar",index:7}
#			mgs:v5.10.0/zombies/save/restore_player {slot:"hotbar.7",group:"hotbar",index:7}
#
# @args		group (string)
#			index (int)
#			slot (string)
#

data modify storage mgs:temp zb_slot set value {}
$data modify storage mgs:temp zb_slot.$(group) set value $(index)
$item modify entity @s $(slot) mgs:v5.10.0/zb_slot_tag

