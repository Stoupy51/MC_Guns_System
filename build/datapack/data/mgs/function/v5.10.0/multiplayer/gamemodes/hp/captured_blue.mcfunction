
#> mgs:v5.10.0/multiplayer/gamemodes/hp/captured_blue
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/hp/score_tick
#

scoreboard players set #hp_xp_captured mgs.data 1
tag @a remove mgs.xp_earner
tag @a[tag=mgs.in_hp_zone] add mgs.xp_earner
tellraw @a[scores={mgs.mp.in_game=1..},tag=!mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"🎯 ","color":"white"},{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" ","color":"gold"}, {"translate":"mgs.captured_the_hardpoint","fallback":"captured the Hardpoint!"}]]
tellraw @a[tag=mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"🎯 ","color":"white"},{"translate":"mgs.blue","fallback":"Blue","color":"blue"},[{"text":" ","color":"gold"}, {"translate":"mgs.captured_the_hardpoint","fallback":"captured the Hardpoint!"}],[" ",{"text":"+20 XP","color":"gold"}]]
execute as @a[tag=mgs.xp_earner] run function mgs:v5.10.0/progression/mp/award_hp_capture
tag @a remove mgs.xp_earner

