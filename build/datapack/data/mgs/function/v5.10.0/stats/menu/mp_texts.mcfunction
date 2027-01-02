
#> mgs:v5.10.0/stats/menu/mp_texts
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/mp with storage mgs:temp _sv.d
#
# @args		ffa_wins (int)
#			ffa_games (int)
#			tdm_wins (int)
#			tdm_games (int)
#			dom_wins (int)
#			dom_games (int)
#			hp_wins (int)
#			hp_games (int)
#			snd_wins (int)
#			snd_games (int)
#			demo_wins (int)
#			demo_games (int)
#			time_h (unknown)
#			time_m (unknown)
#			kd_i (unknown)
#			kd_d (unknown)
#			win_rate_i (unknown)
#			win_rate_d (unknown)
#			accuracy_i (unknown)
#			accuracy_d (unknown)
#

$data modify storage mgs:temp _sv.d.time set value "$(time_h)h $(time_m)m"
$data modify storage mgs:temp _sv.d.kd set value "$(kd_i).$(kd_d)"
$data modify storage mgs:temp _sv.d.win_rate set value "$(win_rate_i).$(win_rate_d)%"
$data modify storage mgs:temp _sv.d.accuracy set value "$(accuracy_i).$(accuracy_d)%"
$data modify storage mgs:temp _sv.d.ffa set value "$(ffa_wins) / $(ffa_games)"
$data modify storage mgs:temp _sv.d.tdm set value "$(tdm_wins) / $(tdm_games)"
$data modify storage mgs:temp _sv.d.dom set value "$(dom_wins) / $(dom_games)"
$data modify storage mgs:temp _sv.d.hp set value "$(hp_wins) / $(hp_games)"
$data modify storage mgs:temp _sv.d.snd set value "$(snd_wins) / $(snd_games)"
$data modify storage mgs:temp _sv.d.demo set value "$(demo_wins) / $(demo_games)"

