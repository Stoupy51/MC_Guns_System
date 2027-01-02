
#> mgs:v5.10.0/zombies/mystery_box/share_at_box
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/weapon/left_click [ at @s & at @n[type=interaction,tag=mgs.mystery_box_pos,distance=..7] ]
#			mgs:v5.10.0/zombies/mystery_box/on_left_click [ at @n[tag=bs.interaction.target] ]
#

# A spinning pull has no weapon yet.
execute unless entity @n[tag=mgs.mb_display,distance=..3] run return fail
execute if entity @n[tag=mgs.mb_display,distance=..3,scores={mgs.mb.anim=1..}] run return fail

# Sharing twice does nothing.
execute if entity @n[tag=mgs.mb_display,distance=..3,tag=mgs.mb_shared] run return fail

execute unless score @s mgs.mb.pid = @n[tag=mgs.mb_display,distance=..3] mgs.mb.buyer run return run function mgs:v5.10.0/zombies/deny/message {msg:'{"translate":"mgs.wait_for_the_current_player_to_collect_their_result","fallback":"Wait for the current player to collect their result.","color":"red"}'}

tag @n[tag=mgs.mb_display,distance=..3] add mgs.mb_shared
playsound minecraft:entity.experience_orb.pickup ambient @s ~ ~ ~ 0.8 1.25
tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s"}],{"translate":"mgs.shared_their_mystery_box_weapon_anyone_can_take_it","fallback":" shared their Mystery Box weapon: anyone can take it!","color":"green"}]

