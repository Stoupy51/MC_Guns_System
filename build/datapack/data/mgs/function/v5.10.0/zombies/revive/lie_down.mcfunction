
#> mgs:v5.10.0/zombies/revive/lie_down
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/on_down
#			mgs:v5.10.0/zombies/whos_who/back_to_body [ at @s ]
#

scoreboard players set @s mgs.zb.downed 1
tag @s add mgs.downed_spectator

# For respawn_near_player: these scores stay as they are while the player is out of the round.
execute at @s summon minecraft:marker run function mgs:v5.10.0/shared/probe_pos
execute store result score @s mgs.mp.bx run data get storage mgs:temp _probe_pos[0]
execute store result score @s mgs.mp.by run data get storage mgs:temp _probe_pos[1]
execute store result score @s mgs.mp.bz run data get storage mgs:temp _probe_pos[2]

# Tombstone: snapshot the perks before they are stripped. Never reached by a Who's Who down.
execute if score @s mgs.zb.perk.tombstone matches 1 run function mgs:v5.10.0/zombies/perks/tombstone_on_down

# Solo Quick Revive: snapshot ownership before lose_all strips the perk, since the auto-revive runs a tick later
# from downed_tick. Recomputed on every down.
tag @s remove mgs.zb_qr_armed
execute if entity @s[tag=mgs.perk.quick_revive] run tag @s add mgs.zb_qr_armed

function mgs:v5.10.0/zombies/perks/lose_all

gamemode spectator @s
ride @s mount @n[tag=mgs.downed_cam,predicate=mgs:v5.10.0/zombies/revive/downed_id_match]

title @s times 0 60 20
title @s title ["☠"]
title @s subtitle [{"translate":"mgs.you_are_down_a_teammate_can_revive_you","fallback":"You are down! A teammate can revive you.","color":"gray"}]
tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"red"}],[{"text":" ","color":"gray"}, {"translate":"mgs.is_down","fallback":"is down!"}]]

