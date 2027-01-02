
#> mgs:v5.10.0/zombies/revive/on_down
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/on_respawn [ at @s ]
#			mgs:v5.10.0/zombies/hurt_player/goes_down [ at @s ]
#

tag @s remove mgs.zb_in_pap_room

# A death takes the effects off and gives the health back.
effect clear @s
effect give @s minecraft:instant_health 1 10 true

# Dying Wish first: off cooldown, it replaces going down with a berserk. Must stay above Who's Who.
execute if score @s mgs.zb.perk.dying_wish matches 1 if score @s mgs.zb.dw_cd matches ..0 run return run function mgs:v5.10.0/zombies/perks/dying_wish_trigger

scoreboard players add @s mgs.zb.downs 1
scoreboard players add @s mgs.st.zb.downs 1

# A doppelganger who rebought Who's Who leaves a new body, and forfeits the first one.
execute if entity @s[tag=mgs.ww_active] if score @s mgs.zb.perk.whos_who matches 1 run function mgs:v5.10.0/zombies/whos_who/forfeit

# Who's Who: play on as a doppelganger with a pistol while the body waits for a revive, solo or co-op.
# It sits above the solo Quick Revive and Tombstone paths, so it wins over both.
execute if score @s mgs.zb.perk.whos_who matches 1 run return run function mgs:v5.10.0/zombies/whos_who/on_down

# Electric Cherry: a full-strength discharge (used == cap == 1) before the perk is stripped (BO behaviour).
scoreboard players set #ec_used mgs.data 1
scoreboard players set #ec_cap mgs.data 1
execute if score @s mgs.special.electric_cherry matches 1 run function mgs:v5.10.0/zombies/perks/electric_cherry_shock

# The body of a doppelganger is still waiting for a revive.
execute if entity @s[tag=mgs.ww_active] run return run function mgs:v5.10.0/zombies/whos_who/back_to_body

scoreboard players set @s mgs.zb.bleed 1200
scoreboard players set @s mgs.zb.revive_p 0
scoreboard players add #downed_id_next mgs.data 1
scoreboard players operation @s mgs.zb.downed_id = #downed_id_next mgs.data
scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.downed_id
function mgs:v5.10.0/zombies/revive/spawn_downed_body

# Hidden while move_camera goes from the player's eyes to behind the body.
data modify entity @n[tag=mgs.downed_hud,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] text_opacity set value 5b
function mgs:v5.10.0/zombies/revive/lie_down

