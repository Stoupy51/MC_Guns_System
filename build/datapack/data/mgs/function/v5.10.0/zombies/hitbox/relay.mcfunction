
#> mgs:v5.10.0/zombies/hitbox/relay
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/place {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/mystery_box/on_right_click"}',executor:"source"} [ as @e[type=minecraft:interaction,tag=mgs.hitbox_new] ]
#			mgs:v5.10.0/zombies/mystery_box/place {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/mystery_box/on_hover"}',executor:"source"} [ as @e[type=minecraft:interaction,tag=mgs.hitbox_new] ]
#			mgs:v5.10.0/zombies/mystery_box/place {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/mystery_box/on_left_click"}',executor:"source"} [ as @e[type=minecraft:interaction,tag=mgs.hitbox_new] ]
#			mgs:v5.10.0/zombies/pap/setup_iter {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/pap/on_right_click"}',executor:"source"} [ as @e[type=minecraft:interaction,tag=mgs.hitbox_new] ]
#			mgs:v5.10.0/zombies/pap/setup_iter {run:'function mgs:v5.10.0/zombies/hitbox/relay {run:"mgs:v5.10.0/zombies/pap/on_hover"}',executor:"source"} [ as @e[type=minecraft:interaction,tag=mgs.hitbox_new] ]
#
# @args		run (string)
#

execute as @n[type=minecraft:interaction,tag=bs.interaction.target] at @s run function mgs:v5.10.0/zombies/hitbox/to_machine
$function $(run)
tag @n[type=minecraft:interaction,tag=bs.interaction.target] remove bs.interaction.target

