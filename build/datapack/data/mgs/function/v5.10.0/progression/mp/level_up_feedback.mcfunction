
#> mgs:v5.10.0/progression/mp/level_up_feedback
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/progression/mp/settle
#

data modify storage smithed.actionbar:input message set value {json:[{"text":"⬆ ","color":"white"},{"translate":"mgs.multiplayer_level","fallback":"Multiplayer level ","color":"gold"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"yellow"}],priority:"override",freeze:60}
function #smithed.actionbar:message
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"⬆ ","color":"white"},{"translate":"mgs.multiplayer_level_up_you_are_now_level","fallback":"Multiplayer level up! You are now level ","color":"yellow"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":".","color":"yellow"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.2

# Run as the player who levelled; #xp_lvl_before holds the previous level.
data modify storage mgs:signals on_level_up set value {side:"mp"}
function #mgs:progression/on_level_up

