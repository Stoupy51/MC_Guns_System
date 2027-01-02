
#> mgs:v5.10.0/zombies/pap/apply_runtime_overrides
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/on_right_click
#			mgs:v5.10.0/zombies/pap/upgrade_core
#			mgs:v5.10.0/zombies/save/rebuild_pap
#

execute if data storage mgs:temp _pap_extract.stats.pap_stats.capacity run function mgs:v5.10.0/zombies/pap/apply_field {field:"capacity"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.remaining_bullets run function mgs:v5.10.0/zombies/pap/apply_field {field:"remaining_bullets"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.reload_time run function mgs:v5.10.0/zombies/pap/apply_field {field:"reload_time"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.reload_end run function mgs:v5.10.0/zombies/pap/apply_field {field:"reload_end"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.reload_mid run function mgs:v5.10.0/zombies/pap/apply_field {field:"reload_mid"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.cooldown run function mgs:v5.10.0/zombies/pap/apply_field {field:"cooldown"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.pellet_count run function mgs:v5.10.0/zombies/pap/apply_field {field:"pellet_count"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.damage run function mgs:v5.10.0/zombies/pap/apply_field {field:"damage"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.decay run function mgs:v5.10.0/zombies/pap/apply_field {field:"decay"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.acc_base run function mgs:v5.10.0/zombies/pap/apply_field {field:"acc_base"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.acc_sneak run function mgs:v5.10.0/zombies/pap/apply_field {field:"acc_sneak"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.acc_walk run function mgs:v5.10.0/zombies/pap/apply_field {field:"acc_walk"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.acc_sprint run function mgs:v5.10.0/zombies/pap/apply_field {field:"acc_sprint"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.acc_jump run function mgs:v5.10.0/zombies/pap/apply_field {field:"acc_jump"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.switch run function mgs:v5.10.0/zombies/pap/apply_field {field:"switch"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.kick run function mgs:v5.10.0/zombies/pap/apply_field {field:"kick"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.push run function mgs:v5.10.0/zombies/pap/apply_field {field:"push"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.weight run function mgs:v5.10.0/zombies/pap/apply_field {field:"weight"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.speed_multiply_base run function mgs:v5.10.0/zombies/pap/apply_field {field:"speed_multiply_base"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.dual_wield run function mgs:v5.10.0/zombies/pap/apply_field {field:"dual_wield"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.proj_speed run function mgs:v5.10.0/zombies/pap/apply_field {field:"proj_speed"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.proj_gravity run function mgs:v5.10.0/zombies/pap/apply_field {field:"proj_gravity"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.proj_lifetime run function mgs:v5.10.0/zombies/pap/apply_field {field:"proj_lifetime"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.proj_model run function mgs:v5.10.0/zombies/pap/apply_field {field:"proj_model"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.expl_radius run function mgs:v5.10.0/zombies/pap/apply_field {field:"expl_radius"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.expl_damage run function mgs:v5.10.0/zombies/pap/apply_field {field:"expl_damage"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.expl_decay run function mgs:v5.10.0/zombies/pap/apply_field {field:"expl_decay"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.fire_mode run function mgs:v5.10.0/zombies/pap/apply_field {field:"fire_mode"}
execute if data storage mgs:temp _pap_extract.stats.pap_stats.fire_modes run function mgs:v5.10.0/zombies/pap/apply_field {field:"fire_modes"}

