
#> mgs:v5.10.0/stats/menu/dots
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/zb {key:"best_round"}
#			mgs:v5.10.0/stats/menu/zb {key:"rounds"}
#			mgs:v5.10.0/stats/menu/zb {key:"games"}
#			mgs:v5.10.0/stats/menu/zb {key:"time"}
#			mgs:v5.10.0/stats/menu/zb {key:"points_earned"}
#			mgs:v5.10.0/stats/menu/zb {key:"points_spent"}
#			mgs:v5.10.0/stats/menu/zb {key:"doors"}
#			mgs:v5.10.0/stats/menu/zb {key:"wallbuys"}
#			mgs:v5.10.0/stats/menu/zb {key:"boxes"}
#			mgs:v5.10.0/stats/menu/zb {key:"barricades"}
#			mgs:v5.10.0/stats/menu/zb {key:"power"}
#			mgs:v5.10.0/stats/menu/zb {key:"kills"}
#			mgs:v5.10.0/stats/menu/zb {key:"headshots"}
#			mgs:v5.10.0/stats/menu/zb {key:"accuracy"}
#			mgs:v5.10.0/stats/menu/zb {key:"shots"}
#			mgs:v5.10.0/stats/menu/zb {key:"hits"}
#			mgs:v5.10.0/stats/menu/zb {key:"downs"}
#			mgs:v5.10.0/stats/menu/zb {key:"deaths"}
#			mgs:v5.10.0/stats/menu/zb {key:"revives"}
#			mgs:v5.10.0/stats/menu/zb {key:"perks"}
#			mgs:v5.10.0/stats/menu/zb {key:"pap"}
#			mgs:v5.10.0/stats/menu/zb {key:"powerups"}
#			mgs:v5.10.0/stats/menu/zb {key:"traps"}
#			mgs:v5.10.0/stats/menu/mp {key:"games"}
#			mgs:v5.10.0/stats/menu/mp {key:"wins"}
#			mgs:v5.10.0/stats/menu/mp {key:"losses"}
#			mgs:v5.10.0/stats/menu/mp {key:"win_rate"}
#			mgs:v5.10.0/stats/menu/mp {key:"time"}
#			mgs:v5.10.0/stats/menu/mp {key:"ffa"}
#			mgs:v5.10.0/stats/menu/mp {key:"tdm"}
#			mgs:v5.10.0/stats/menu/mp {key:"dom"}
#			mgs:v5.10.0/stats/menu/mp {key:"hp"}
#			mgs:v5.10.0/stats/menu/mp {key:"snd"}
#			mgs:v5.10.0/stats/menu/mp {key:"demo"}
#			mgs:v5.10.0/stats/menu/mp {key:"kills"}
#			mgs:v5.10.0/stats/menu/mp {key:"deaths"}
#			mgs:v5.10.0/stats/menu/mp {key:"kd"}
#			mgs:v5.10.0/stats/menu/mp {key:"headshots"}
#			mgs:v5.10.0/stats/menu/mp {key:"accuracy"}
#			mgs:v5.10.0/stats/menu/mp {key:"shots"}
#			mgs:v5.10.0/stats/menu/mp {key:"hits"}
#			mgs:v5.10.0/stats/menu/mp {key:"objectives"}
#			mgs:v5.10.0/stats/menu/mp {key:"captures"}
#			mgs:v5.10.0/stats/menu/mp {key:"plants"}
#			mgs:v5.10.0/stats/menu/mp {key:"defuses"}
#			mgs:v5.10.0/stats/menu/mi {key:"games"}
#			mgs:v5.10.0/stats/menu/mi {key:"completed"}
#			mgs:v5.10.0/stats/menu/mi {key:"time"}
#			mgs:v5.10.0/stats/menu/mi {key:"kills"}
#			mgs:v5.10.0/stats/menu/mi {key:"deaths"}
#			mgs:v5.10.0/stats/menu/mi {key:"kd"}
#			mgs:v5.10.0/stats/menu/mi {key:"headshots"}
#			mgs:v5.10.0/stats/menu/mi {key:"accuracy"}
#			mgs:v5.10.0/stats/menu/mi {key:"shots"}
#			mgs:v5.10.0/stats/menu/mi {key:"hits"}
#
# @args		key (string)
#

$data modify storage mgs:temp _dots set value {key:"$(key)",full:"........................"}
$data modify storage mgs:temp _dots.text set string storage mgs:temp _sv.d.$(key)
execute store result storage mgs:temp _dots.start int 3 run data get storage mgs:temp _dots.text
$data modify storage mgs:temp _sv.d.$(key)_pad set value ""
function mgs:v5.10.0/stats/menu/dots_cut with storage mgs:temp _dots

