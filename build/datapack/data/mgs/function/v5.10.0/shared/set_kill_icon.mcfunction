
#> mgs:v5.10.0/shared/set_kill_icon
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/simulate_death with storage mgs:temp _mp_death.weapon.stats
#			mgs:v5.10.0/multiplayer/vanilla_kill_credit {base_weapon:"combat_knife"}
#			mgs:v5.10.0/missions/simulate_death with storage mgs:temp _mi_death.weapon.stats
#
# @args		base_weapon (string)
#

$data modify storage mgs:temp kill_icon set value [" ",{"translate":"mgs.picture.$(base_weapon)","fallback":"","font":"mgs:kill_icons","color":"white","shadow_color":[0,0,0,0]}]

