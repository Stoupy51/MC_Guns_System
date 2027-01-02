
#> mgs:v5.10.0/zombies/whos_who/on_down
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/on_down
#			mgs:v5.10.0/zombies/revive/void_revive_whos_who [ at @s ]
#

# Before anything is stripped.
scoreboard players operation @s mgs.zb.wwp.juggernog = @s mgs.zb.perk.juggernog
scoreboard players operation @s mgs.zb.wwp.speed_cola = @s mgs.zb.perk.speed_cola
scoreboard players operation @s mgs.zb.wwp.double_tap = @s mgs.zb.perk.double_tap
execute store success score @s mgs.zb.wwp.quick_revive if entity @s[tag=mgs.perk.quick_revive]
scoreboard players operation @s mgs.zb.wwp.mule_kick = @s mgs.zb.perk.mule_kick
scoreboard players operation @s mgs.zb.wwp.stamin_up = @s mgs.zb.perk.stamin_up
scoreboard players operation @s mgs.zb.wwp.phd_flopper = @s mgs.zb.perk.phd_flopper
scoreboard players operation @s mgs.zb.wwp.deadshot = @s mgs.zb.perk.deadshot
scoreboard players operation @s mgs.zb.wwp.timeslip = @s mgs.zb.perk.timeslip
scoreboard players operation @s mgs.zb.wwp.electric_cherry = @s mgs.zb.perk.electric_cherry
scoreboard players operation @s mgs.zb.wwp.tombstone = @s mgs.zb.perk.tombstone
scoreboard players operation @s mgs.zb.wwp.dying_wish = @s mgs.zb.perk.dying_wish
scoreboard players operation @s mgs.zb.wwp.widows_wine = @s mgs.zb.perk.widows_wine

scoreboard players add #downed_id_next mgs.data 1
scoreboard players operation @s mgs.zb.downed_id = #downed_id_next mgs.data
execute store result storage mgs:temp _ww_id.id int 1 run scoreboard players get @s mgs.zb.downed_id
# The bullets of the held gun live in the scores, which the pistol takes over.
function mgs:v5.10.0/ammo/update_old_weapon
function mgs:v5.10.0/zombies/whos_who/snapshot_inv with storage mgs:temp _ww_id

# The same revivable mannequin and HUD as a normal down.
function mgs:v5.10.0/zombies/revive/spawn_downed_body

function mgs:v5.10.0/zombies/perks/lose_all

# Only the starting knife and pistol kit.
clear @s
gamemode adventure @s
function mgs:v5.10.0/zombies/inventory/give_respawn_loadout

# At the unlocked player spawn nearest the body but at least 10 blocks away (else the nearest one).
tag @s add mgs.spawn_pending
scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.downed_id
scoreboard players set #has_candidate mgs.data 0
execute as @e[type=minecraft:mannequin,tag=mgs.downed_mannequin,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] at @s store success score #has_candidate mgs.data run tag @n[tag=mgs.spawn_point,tag=mgs.spawn_zb_player,tag=mgs.spawn_unlocked,distance=10..] add mgs.spawn_candidate
execute if score #has_candidate mgs.data matches 0 as @e[type=minecraft:mannequin,tag=mgs.downed_mannequin,predicate=mgs:v5.10.0/zombies/revive/downed_id_match] at @s run tag @n[tag=mgs.spawn_point,tag=mgs.spawn_zb_player,tag=mgs.spawn_unlocked] add mgs.spawn_candidate
execute as @n[tag=mgs.spawn_candidate] run function mgs:v5.10.0/shared/tp_to_spawn {mode:"zombies"}
tag @e[tag=mgs.spawn_candidate] remove mgs.spawn_candidate
tag @a[tag=mgs.spawn_pending] remove mgs.spawn_pending

# A second of grace: the shot that put them down may still have pellets to fire, and their health only comes back next tick.
effect give @s minecraft:resistance 1 4 true

tag @s add mgs.ww_active
scoreboard players set @s mgs.zb.bleed 1200
scoreboard players set @s mgs.zb.revive_p 0

title @s times 5 40 15
title @s title ["👥"]
title @s subtitle [{"translate":"mgs.whos_who_revive_your_body_or_fight_on","fallback":"Who's Who: revive your body, or fight on!","color":"dark_aqua"}]
tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"aqua"}],{"translate":"mgs.went_down_but_plays_on_as_a_doppelganger","fallback":" went down but plays on as a doppelganger!","color":"gray"}]

