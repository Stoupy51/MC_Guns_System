
#> mgs:v5.10.0/zombies/doors/announce_progress
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/doors/on_right_click
#

tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"yellow"}],[{"text":" ","color":"green"}, {"translate":"mgs.chipped_in","fallback":"chipped in "}],{"score":{"name":"#door_price","objective":"mgs.data"},"color":"yellow"},[{"text":" ","color":"green"}, {"translate":"mgs.points_for","fallback":"points for "}],{"storage":"mgs:temp","nbt":"_door_hover_name","color":"gold","interpret":true},{"text":"  (","color":"gray"},{"score":{"name":"#door_paid","objective":"mgs.data"},"color":"green"},{"text":"/","color":"gray"},{"score":{"name":"#door_total","objective":"mgs.data"},"color":"yellow"},{"text":")","color":"gray"}]
playsound minecraft:block.note_block.bit ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 0.6 0.9

