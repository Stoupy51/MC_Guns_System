
#> mgs:v5.10.0/zombies/whos_who/revive_complete
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/whos_who/owner_tick
#

function mgs:v5.10.0/zombies/whos_who/recover
execute if score @s mgs.zb.perk.juggernog matches 1.. run attribute @s minecraft:max_health base set 40
effect give @s minecraft:instant_health 1 10 true

scoreboard players operation #my_downed_id mgs.data = @s mgs.zb.downed_id
function mgs:v5.10.0/zombies/revive/hide_body
scoreboard players set @s mgs.zb.bleed 0
scoreboard players set @s mgs.zb.revive_p 0

title @s times 5 40 15
title @s title ["❤"]
title @s subtitle [{"translate":"mgs.body_revived_you_are_whole_again","fallback":"Body revived: you are whole again!","color":"green"}]

# Paid like any revive, but not to an owner bringing their own body back.
tag @s remove mgs.zb_reviver
tag @a remove mgs.xp_earner
tag @a[tag=mgs.zb_reviver] add mgs.xp_earner
tellraw @a[scores={mgs.zb.in_game=1..},tag=!mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"green"}],{"translate":"mgs.s_body_was_revived_they_are_whole_again","fallback":"'s body was revived: they are whole again!","color":"gray"}]
tellraw @a[tag=mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"green"}],{"translate":"mgs.s_body_was_revived_they_are_whole_again","fallback":"'s body was revived: they are whole again!","color":"gray"},[" ",{"text":"+10 XP","color":"gold"}]]
execute as @a[tag=mgs.xp_earner] run function mgs:v5.10.0/progression/zb/award_revive
tag @a remove mgs.xp_earner
playsound minecraft:entity.experience_orb.pickup ambient @s ~ ~ ~ 0.8 1.25

