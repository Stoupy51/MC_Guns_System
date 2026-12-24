
#> mgs:v5.5.0/zombies/rejoin
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/zombies/on_rejoin
#

# The preparation or the freeze they left in may be over.
attribute @s minecraft:movement_speed base reset
attribute @s minecraft:jump_strength base reset
execute if score #zb_freeze mgs.data matches 1.. run function mgs:v5.5.0/zombies/freeze_player
tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"selector":"@s"},[{"text":" ","color":"green"}, {"translate":"mgs.is_back_in_the_game","fallback":"is back in the game."}]]

# A body is removed while its owner is away (revive/orphan_check). A downed player then comes back as at a round end, a doppelganger without a body forfeits it.
scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.downed_id
execute if entity @s[tag=mgs.downed_spectator] unless entity @e[type=minecraft:mannequin,tag=mgs.downed_mannequin,predicate=mgs:v5.5.0/zombies/revive/downed_id_match] run function mgs:v5.5.0/zombies/revive/do_round_respawn
scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.ww.id
execute if entity @s[tag=mgs.ww_active] unless entity @e[type=minecraft:mannequin,tag=mgs.downed_mannequin,predicate=mgs:v5.5.0/zombies/revive/downed_id_match] run function mgs:v5.5.0/zombies/whos_who/forfeit

