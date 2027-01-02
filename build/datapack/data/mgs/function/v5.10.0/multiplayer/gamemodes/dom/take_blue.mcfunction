
#> mgs:v5.10.0/multiplayer/gamemodes/dom/take_blue
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/capture_blue
#

scoreboard players set @s mgs.mp.dom_owner 2
tag @a remove mgs.xp_earner
tag @a[distance=..5,gamemode=!spectator,scores={mgs.mp.in_game=1,mgs.mp.team=2}] add mgs.xp_earner
tellraw @a[scores={mgs.mp.in_game=1..},tag=!mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" ","color":"yellow"}, {"translate":"mgs.captured_point","fallback":"captured point "}],{"entity":"@s","nbt":"data.label","interpret":true},{"text":"!","color":"yellow"}]
tellraw @a[tag=mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" ","color":"yellow"}, {"translate":"mgs.captured_point","fallback":"captured point "}],{"entity":"@s","nbt":"data.label","interpret":true},{"text":"!","color":"yellow"},[" ",{"text":"+20 XP","color":"gold"}]]
execute as @a[tag=mgs.xp_earner] run function mgs:v5.10.0/progression/mp/award_dom_capture
tag @a remove mgs.xp_earner
playsound minecraft:block.note_block.bell player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 0.8

