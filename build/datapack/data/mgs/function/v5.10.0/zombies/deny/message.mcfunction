
#> mgs:v5.10.0/zombies/deny/message
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/zombies/kino_der_toten/teleporter/on_theater_click {msg:'{"translate":"mgs.the_teleporter_is_recharging","fallback":"The teleporter is recharging...","color":"yellow"}'} [ at @s ]
#			mgs:v5.10.0/zombies/mystery_box/on_right_click {msg:'{"translate":"mgs.the_mystery_box_is_moving","fallback":"The Mystery Box is moving...","color":"yellow"}'}
#			mgs:v5.10.0/zombies/mystery_box/share_at_box {msg:'{"translate":"mgs.wait_for_the_current_player_to_collect_their_result","fallback":"Wait for the current player to collect their result.","color":"red"}'}
#			mgs:v5.10.0/zombies/mystery_box/box_click {msg:'{"translate":"mgs.mystery_box_is_already_in_use","fallback":"Mystery Box is already in use.","color":"red"}'}
#			mgs:v5.10.0/zombies/mystery_box/box_click {msg:'{"translate":"mgs.wait_for_the_current_player_to_collect_their_result","fallback":"Wait for the current player to collect their result.","color":"red"}'}
#			mgs:v5.10.0/zombies/mystery_box/result_all_owned {msg:'{"translate":"mgs.you_already_own_all_available_mystery_box_weapons_points_refunde","fallback":"You already own all available Mystery Box weapons. Points refunded.","color":"yellow"}'} [ as @a[scores={mgs.zb.in_game=1}] ]
#			mgs:v5.10.0/zombies/pap/on_right_click {msg:'{"translate":"mgs.already_processing_a_weapon","fallback":"Already processing a weapon...","color":"yellow"}'}
#			mgs:v5.10.0/zombies/pap/on_right_click {msg:'{"translate":"mgs.this_pack_a_punch_machine_requires_power","fallback":"This Pack-a-Punch machine requires power.","color":"red"}'}
#			mgs:v5.10.0/zombies/pap/on_right_click {msg:'{"translate":"mgs.hold_weapon_slot_1_2_or_3_to_use_pack_a_punch","fallback":"Hold weapon slot 1, 2, or 3 to use Pack-a-Punch.","color":"red"}'}
#			mgs:v5.10.0/zombies/pap/on_right_click {msg:'{"translate":"mgs.selected_slot_does_not_contain_a_weapon","fallback":"Selected slot does not contain a weapon.","color":"red"}'}
#			mgs:v5.10.0/zombies/pap/on_right_click {msg:'{"translate":"mgs.this_weapon_cannot_be_pack_a_punched","fallback":"This weapon cannot be Pack-a-Punched.","color":"red"}'}
#			mgs:v5.10.0/zombies/pap/anim/collect {msg:'{"translate":"mgs.this_upgraded_weapon_belongs_to_another_player","fallback":"This upgraded weapon belongs to another player.","color":"red"}'}
#			mgs:v5.10.0/zombies/pap/upgrade_core {msg:'{"translate":"mgs.hold_weapon_slot_1_2_or_3_to_use_pack_a_punch","fallback":"Hold weapon slot 1, 2, or 3 to use Pack-a-Punch.","color":"red"}'}
#			mgs:v5.10.0/zombies/pap/upgrade_core {msg:'{"translate":"mgs.selected_slot_does_not_contain_a_weapon","fallback":"Selected slot does not contain a weapon.","color":"red"}'}
#			mgs:v5.10.0/zombies/pap/upgrade_core {msg:'{"translate":"mgs.this_weapon_cannot_be_pack_a_punched","fallback":"This weapon cannot be Pack-a-Punched.","color":"red"}'}
#			mgs:v5.10.0/zombies/power/on_activate {msg:'{"translate":"mgs.power_is_already_on","fallback":"Power is already on.","color":"yellow"}'}
#			mgs:v5.10.0/zombies/doors/on_right_click {msg:'[{"translate":"mgs.locked_until_round","fallback":"Locked until round ","color":"red"},{"score":{"name":"#door_min_round","objective":"mgs.data"},"color":"gold"}]'}
#			mgs:v5.10.0/zombies/wallbuys/buy_knife {msg:'{"translate":"mgs.you_already_own_this_knife","fallback":"You already own this knife.","color":"yellow"}'}
#			mgs:v5.10.0/zombies/wallbuys/refill_lethal {msg:'{"translate":"mgs.your_equipment_is_already_full","fallback":"Your equipment is already full.","color":"yellow"}'}
#			mgs:v5.10.0/zombies/wallbuys/refill_tactical {msg:'{"translate":"mgs.your_equipment_is_already_full","fallback":"Your equipment is already full.","color":"yellow"}'}
#			mgs:v5.10.0/zombies/perks/on_right_click {msg:'{"translate":"mgs.this_perk_machine_requires_power","fallback":"This perk machine requires power.","color":"red"}'}
#			mgs:v5.10.0/zombies/perks/on_right_click {msg:'{"translate":"mgs.you_already_own_this_perk","fallback":"You already own this perk.","color":"yellow"}'}
#			mgs:v5.10.0/zombies/perks/on_right_click {msg:'{"translate":"mgs.quick_revive_is_spent_3_3_self_revives_used_this_game","fallback":"Quick Revive is spent (3/3 self-revives used this game).","color":"yellow"}'}
#			mgs:v5.10.0/zombies/wunderfizz/on_right_click {msg:'{"translate":"mgs.der_wunderfizz_is_moving_2","fallback":"Der Wunderfizz is moving...","color":"yellow"}'}
#			mgs:v5.10.0/zombies/wunderfizz/on_right_click {msg:'{"translate":"mgs.this_der_wunderfizz_requires_power","fallback":"This Der Wunderfizz requires power.","color":"red"}'}
#			mgs:v5.10.0/zombies/wunderfizz/machine_click {msg:'{"translate":"mgs.der_wunderfizz_is_already_spinning","fallback":"Der Wunderfizz is already spinning.","color":"red"}'}
#			mgs:v5.10.0/zombies/wunderfizz/machine_click {msg:'{"translate":"mgs.wait_for_the_buyer_to_collect_their_perk","fallback":"Wait for the buyer to collect their perk.","color":"red"}'}
#			mgs:v5.10.0/zombies/wunderfizz/try_use {msg:'{"translate":"mgs.you_already_own_every_available_perk_points_refunded","fallback":"You already own every available perk. Points refunded.","color":"yellow"}'}
#			mgs:v5.10.0/zombies/traps/on_right_click {msg:'{"translate":"mgs.this_trap_requires_power","fallback":"This trap requires power.","color":"red"}'}
#			mgs:v5.10.0/zombies/traps/on_right_click {msg:'{"translate":"mgs.trap_is_on_cooldown_and_not_ready_yet","fallback":"Trap is on cooldown and not ready yet.","color":"yellow"}'}
#
# @args		msg (string)
#

$tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],$(msg)]
playsound minecraft:entity.villager.no ambient @s ~ ~ ~ 0.8 1.0

