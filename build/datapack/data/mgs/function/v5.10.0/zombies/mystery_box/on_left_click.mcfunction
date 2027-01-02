
#> mgs:v5.10.0/zombies/mystery_box/on_left_click
#
# @within	mgs:v5.10.0/dialog/close_then
#

# A plain left click is a normal swing.
execute unless predicate mgs:v5.10.0/is_sneaking run return fail
execute unless data storage mgs:zombies game{state:"active"} run return fail
execute at @n[tag=bs.interaction.target] run function mgs:v5.10.0/zombies/mystery_box/share_at_box

