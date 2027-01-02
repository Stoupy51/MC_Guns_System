
#> mgs:v5.10.0/zombies/perks/announce_progress
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/on_right_click
#

function mgs:v5.10.0/zombies/perks/get_hover_name
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"text":"🥤 ","color":"white"},{"storage":"mgs:temp","nbt":"_pk_hover_name","color":"light_purple","interpret":true},{"text":": ","color":"gray"},{"score":{"name":"#pk_paid","objective":"mgs.data"},"color":"green"},{"text":"/","color":"gray"},{"score":{"name":"#pk_total","objective":"mgs.data"},"color":"yellow"},[{"text":" ","color":"gray"}, {"translate":"mgs.points_paid","fallback":"points paid"}]]
playsound minecraft:block.note_block.pling ambient @s ~ ~ ~ 0.8 1.45

