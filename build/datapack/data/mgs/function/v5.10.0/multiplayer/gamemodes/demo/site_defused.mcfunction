
#> mgs:v5.10.0/multiplayer/gamemodes/demo/site_defused
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/demo/site_defuse_tick
#

tag @a remove mgs.xp_earner
tag @a[tag=mgs.demo_defuser] add mgs.xp_earner
execute as @a[tag=mgs.xp_earner] run function mgs:v5.10.0/progression/mp/award_bomb_defuse

scoreboard players set @s mgs.demo_state 0
scoreboard players set @s mgs.demo_prog 0
scoreboard players set @s mgs.demo_fuse 0
scoreboard players set @s mgs.demo_owner 0
kill @e[tag=mgs.demo_bomb,distance=..2]
kill @e[tag=mgs.demo_bomb_vis,distance=..2]
kill @e[tag=mgs.demo_bomb_hud,distance=..2]
function mgs:v5.10.0/multiplayer/gamemodes/zones/paint {color:"FFAA00"}

tellraw @a[scores={mgs.mp.in_game=1..},tag=!mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"💣 ","color":"white"},{"translate":"mgs.bomb_defused_at","fallback":"BOMB DEFUSED AT ","color":"aqua","bold":true,"extra":[{"entity":"@s","nbt":"data.label","interpret":true},{"text":"!"}]}]
tellraw @a[tag=mgs.xp_earner] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"💣 ","color":"white"},{"translate":"mgs.bomb_defused_at","fallback":"BOMB DEFUSED AT ","color":"aqua","bold":true,"extra":[{"entity":"@s","nbt":"data.label","interpret":true},{"text":"!"}]},[" ",{"text":"+25 XP","color":"gold"}]]
tag @a remove mgs.xp_earner
playsound minecraft:block.note_block.bit player @a[scores={mgs.mp.in_game=1..}] ~ ~ ~ 1 1.5

