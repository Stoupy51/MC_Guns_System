
#> mgs:v5.10.0/zombies/perks/default_model
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/setup_iter with storage mgs:temp _pk_disp
#			mgs:v5.10.0/maps/editor/displays/perk_machine with storage mgs:temp _pk_disp
#
# @args		perk_id (unknown)
#

$data modify storage mgs:temp _pk_disp merge value {item_model:"mgs:perk_machine_$(perk_id)",unlit_model:"mgs:perk_machine_$(perk_id)_disabled"}

