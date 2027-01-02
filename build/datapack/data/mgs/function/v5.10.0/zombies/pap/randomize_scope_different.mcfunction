
#> mgs:v5.10.0/zombies/pap/randomize_scope_different
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/randomize_scope_different with storage mgs:temp _pap_extract.stats
#			mgs:v5.10.0/zombies/pap/repap_scope_only with storage mgs:temp _pap_extract.stats
#			mgs:v5.10.0/zombies/pap/free_scope_reroll with storage mgs:temp _pap_extract.stats
#
# @args		base_weapon (unknown)
#

# Nothing to pick with fewer than 2 variants.
$data modify storage mgs:temp _pap_scopes set from storage mgs:zombies scope_variants."$(base_weapon)"
execute unless data storage mgs:temp _pap_scopes[1] run return 0

function mgs:v5.10.0/zombies/pap/randomize_scope with storage mgs:temp _pap_extract.stats

# `data modify ... set` succeeds only when the value changes.
execute store success score #pap_scope_changed mgs.data run data modify storage mgs:temp _pap_old_weapon set from storage mgs:temp _pap_extract.weapon

# Terminates: there are 2+ variants.
execute if score #pap_scope_changed mgs.data matches 0 run function mgs:v5.10.0/zombies/pap/randomize_scope_different with storage mgs:temp _pap_extract.stats

