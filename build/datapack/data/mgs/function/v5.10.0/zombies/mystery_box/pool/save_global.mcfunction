
#> mgs:v5.10.0/zombies/mystery_box/pool/save_global
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/zombies/mystery_box/pool/dialog_global {ak47:$(ak47),m16a4:$(m16a4),famas:$(famas),aug:$(aug),m4a1:$(m4a1),fnfal:$(fnfal),g3a3:$(g3a3),scar17:$(scar17),mp5:$(mp5),mp7:$(mp7),mac10:$(mac10),ppsh41:$(ppsh41),sten:$(sten),m249:$(m249),rpk:$(rpk),svd:$(svd),m82:$(m82),mosin:$(mosin),m24:$(m24),spas12:$(spas12),m500:$(m500),m590:$(m590),rpg7:$(rpg7),m1911:$(m1911),m9:$(m9),deagle:$(deagle),makarov:$(makarov),glock17:$(glock17),glock18:$(glock18),vz61:$(vz61),ray_gun:$(ray_gun),monkey_bomb:$(monkey_bomb)}
#
# @args		ak47 (unknown)
#			m16a4 (unknown)
#			famas (unknown)
#			aug (unknown)
#			m4a1 (unknown)
#			fnfal (unknown)
#			g3a3 (unknown)
#			scar17 (unknown)
#			mp5 (unknown)
#			mp7 (unknown)
#			mac10 (unknown)
#			ppsh41 (unknown)
#			sten (unknown)
#			m249 (unknown)
#			rpk (unknown)
#			svd (unknown)
#			m82 (unknown)
#			mosin (unknown)
#			m24 (unknown)
#			spas12 (unknown)
#			m500 (unknown)
#			m590 (unknown)
#			rpg7 (unknown)
#			m1911 (unknown)
#			m9 (unknown)
#			deagle (unknown)
#			makarov (unknown)
#			glock17 (unknown)
#			glock18 (unknown)
#			vz61 (unknown)
#			ray_gun (unknown)
#			monkey_bomb (unknown)
#

$function mgs:v5.10.0/zombies/mystery_box/pool/read_weights {ak47:$(ak47),m16a4:$(m16a4),famas:$(famas),aug:$(aug),m4a1:$(m4a1),fnfal:$(fnfal),g3a3:$(g3a3),scar17:$(scar17),mp5:$(mp5),mp7:$(mp7),mac10:$(mac10),ppsh41:$(ppsh41),sten:$(sten),m249:$(m249),rpk:$(rpk),svd:$(svd),m82:$(m82),mosin:$(mosin),m24:$(m24),spas12:$(spas12),m500:$(m500),m590:$(m590),rpg7:$(rpg7),m1911:$(m1911),m9:$(m9),deagle:$(deagle),makarov:$(makarov),glock17:$(glock17),glock18:$(glock18),vz61:$(vz61),ray_gun:$(ray_gun),monkey_bomb:$(monkey_bomb)}

# The default weights saved untouched keep following the pack, whatever they become.
data modify storage mgs:temp _mb_same set from storage mgs:temp _mb_pool
data remove storage mgs:temp _mb_same[{weight:0}]
execute store success score #mb_edited mgs.data run data modify storage mgs:temp _mb_same set from storage mgs:zombies mystery_box_default_pool
execute if score #mb_edited mgs.data matches 0 run return run function mgs:v5.10.0/zombies/mystery_box/pool/clear_global

data modify storage mgs:config zombies.mystery_box_pool set from storage mgs:temp _mb_pool
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.global_mystery_box_pool_saved_it_applies_from_the_next_game","fallback":"Global mystery box pool saved; it applies from the next game.","color":"green"}]

