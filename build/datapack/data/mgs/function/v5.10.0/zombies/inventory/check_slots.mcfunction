
#> mgs:v5.10.0/zombies/inventory/check_slots
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/inventory/on_change
#

# Always forbidden.
execute if items entity @s hotbar.5 * run function mgs:v5.10.0/zombies/inventory/drop_wrong_slot_item {slot:"hotbar.5"}

execute unless items entity @s hotbar.8 *[custom_data~{mgs:{zb_info:true,zombies:{hotbar:8}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.8",match:"*[custom_data~{mgs:{zb_info:true,zombies:{hotbar:8}}}]",expected_nbt:{mgs:{zb_info:true,zombies:{hotbar:8}}}}
execute unless items entity @s hotbar.7 *[custom_data~{mgs:{gun:true,zombies:{hotbar:7}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.7",match:"*[custom_data~{mgs:{gun:true,zombies:{hotbar:7}}}]",expected_nbt:{mgs:{gun:true,zombies:{hotbar:7}}}}
execute unless items entity @s hotbar.6 *[custom_data~{mgs:{gun:true,zombies:{hotbar:6}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.6",match:"*[custom_data~{mgs:{gun:true,zombies:{hotbar:6}}}]",expected_nbt:{mgs:{gun:true,zombies:{hotbar:6}}}}
execute unless items entity @s hotbar.2 *[custom_data~{mgs:{gun:true,zombies:{hotbar:2}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.2",match:"*[custom_data~{mgs:{gun:true,zombies:{hotbar:2}}}]",expected_nbt:{mgs:{gun:true,zombies:{hotbar:2}}}}
execute unless items entity @s hotbar.1 *[custom_data~{mgs:{gun:true,zombies:{hotbar:1}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.1",match:"*[custom_data~{mgs:{gun:true,zombies:{hotbar:1}}}]",expected_nbt:{mgs:{gun:true,zombies:{hotbar:1}}}}
execute unless items entity @s hotbar.0 *[custom_data~{mgs:{knife:true,zombies:{hotbar:0}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.0",match:"*[custom_data~{mgs:{knife:true,zombies:{hotbar:0}}}]",expected_nbt:{mgs:{knife:true,zombies:{hotbar:0}}}}
execute unless items entity @s inventory.1 *[custom_data~{mgs:{magazine:true,zombies:{inventory:1}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"inventory.1",match:"*[custom_data~{mgs:{magazine:true,zombies:{inventory:1}}}]",expected_nbt:{mgs:{magazine:true,zombies:{inventory:1}}}}
execute unless items entity @s inventory.2 *[custom_data~{mgs:{magazine:true,zombies:{inventory:2}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"inventory.2",match:"*[custom_data~{mgs:{magazine:true,zombies:{inventory:2}}}]",expected_nbt:{mgs:{magazine:true,zombies:{inventory:2}}}}

# Mule Kick unlocks the third weapon and magazine slots.
execute if score @s mgs.zb.perk.mule_kick matches 1 unless items entity @s hotbar.3 *[custom_data~{mgs:{gun:true,zombies:{hotbar:3}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.3",match:"*[custom_data~{mgs:{gun:true,zombies:{hotbar:3}}}]",expected_nbt:{mgs:{gun:true,zombies:{hotbar:3}}}}
execute if score @s mgs.zb.perk.mule_kick matches 1 unless items entity @s inventory.3 *[custom_data~{mgs:{magazine:true,zombies:{inventory:3}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"inventory.3",match:"*[custom_data~{mgs:{magazine:true,zombies:{inventory:3}}}]",expected_nbt:{mgs:{magazine:true,zombies:{inventory:3}}}}
execute unless score @s mgs.zb.perk.mule_kick matches 1 run item replace entity @s hotbar.3 with air
execute unless score @s mgs.zb.perk.mule_kick matches 1 run item replace entity @s inventory.3 with air

# Manual abilities only.
execute if score @s mgs.zb.ability matches 3.. unless items entity @s hotbar.4 *[custom_data~{mgs:{zb_ability_item:true,zombies:{hotbar:4}}}] run function mgs:v5.10.0/zombies/inventory/enforce_slot {slot:"hotbar.4",match:"*[custom_data~{mgs:{zb_ability_item:true,zombies:{hotbar:4}}}]",expected_nbt:{mgs:{zb_ability_item:true,zombies:{hotbar:4}}}}
execute unless score @s mgs.zb.ability matches 3.. run item replace entity @s hotbar.4 with air

# Tagged items cannot be dragged out of the managed inventory.
execute if items entity @s player.cursor * run function mgs:v5.10.0/zombies/inventory/drop_wrong_slot_item {slot:"player.cursor"}

# Orphaned magazines (the gun was lost in PaP), except slots still in PaP.
execute unless score @s mgs.zb.pap_s matches 1 unless items entity @s hotbar.1 *[custom_data~{mgs:{gun:true}}] if items entity @s inventory.1 *[custom_data~{mgs:{magazine:true}}] run item replace entity @s inventory.1 with air
execute unless score @s mgs.zb.pap_s matches 2 unless items entity @s hotbar.2 *[custom_data~{mgs:{gun:true}}] if items entity @s inventory.2 *[custom_data~{mgs:{magazine:true}}] run item replace entity @s inventory.2 with air
execute unless score @s mgs.zb.pap_s matches 3 unless items entity @s hotbar.3 *[custom_data~{mgs:{gun:true}}] if items entity @s inventory.3 *[custom_data~{mgs:{magazine:true}}] run item replace entity @s inventory.3 with air

