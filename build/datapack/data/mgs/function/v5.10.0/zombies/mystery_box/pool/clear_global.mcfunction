
#> mgs:v5.10.0/zombies/mystery_box/pool/clear_global
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/zombies/mystery_box/pool/dialog_global
#			mgs:v5.10.0/zombies/mystery_box/pool/save_global
#

data remove storage mgs:config zombies.mystery_box_pool
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.the_mystery_box_follows_the_weights_of_the_pack_it_applies_from_","fallback":"The mystery box follows the weights of the pack; it applies from the next game.","color":"green"}]

