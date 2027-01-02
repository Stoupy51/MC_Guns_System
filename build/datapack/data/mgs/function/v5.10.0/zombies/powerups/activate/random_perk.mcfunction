
#> mgs:v5.10.0/zombies/powerups/activate/random_perk
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/admin/powerup
#			mgs:v5.10.0/zombies/powerups/dispatch_activate
#

tag @p[tag=mgs.pu_collecting] add mgs.pool_target
execute store success score #pool_all_perks mgs.data if data storage mgs:zombies game.map.wunderfizz[{all_perks:1b}]
function mgs:v5.10.0/zombies/perks/pool/choose
tag @a[tag=mgs.pool_target] remove mgs.pool_target

execute if score #pool_chosen mgs.data matches ..-1 run return run tellraw @p[tag=mgs.pu_collecting] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_already_own_every_available_perk","fallback":"You already own every available perk!","color":"yellow"}]

execute as @p[tag=mgs.pu_collecting] run function mgs:v5.10.0/zombies/perks/apply with storage mgs:temp _pool

tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.powerup.random_perk","fallback":"","font":"mgs:powerups","color":"white","shadow_color":0},[{"text":" ","color":"light_purple"}, {"translate":"mgs.random_perk_dropped_for","fallback":"Random Perk dropped for "}],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@p[tag=mgs.pu_collecting]","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@p[tag=mgs.pu_collecting]","color":"light_purple","bold":true}],{"text":"!","color":"light_purple"}]
execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/powerups/random_perk ambient @s ~ ~ ~ 0.7 1.0

