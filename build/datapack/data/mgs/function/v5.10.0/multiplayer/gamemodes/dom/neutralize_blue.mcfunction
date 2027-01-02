
#> mgs:v5.10.0/multiplayer/gamemodes/dom/neutralize_blue
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/capture_blue
#

scoreboard players set @s mgs.mp.dom_owner 0
tag @a remove mgs.xp_earner
tag @a[distance=..5,gamemode=!spectator,scores={mgs.mp.in_game=1,mgs.mp.team=2}] add mgs.xp_earner
tellraw @a[scores={mgs.mp.in_game=1..},tag=!mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.point_2","fallback":"Point ","color":"yellow"},{"entity":"@s","nbt":"data.label","interpret":true},[{"text":" ","color":"yellow"}, {"translate":"mgs.neutralized","fallback":"neutralized!"}]]
tellraw @a[tag=mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.point_2","fallback":"Point ","color":"yellow"},{"entity":"@s","nbt":"data.label","interpret":true},[{"text":" ","color":"yellow"}, {"translate":"mgs.neutralized","fallback":"neutralized!"}],[" ",{"text":"+5 XP","color":"gold"}]]
execute as @a[tag=mgs.xp_earner] run function mgs:v5.10.0/progression/mp/award_dom_neutralize
tag @a remove mgs.xp_earner
playsound minecraft:block.note_block.bass player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 0.5

