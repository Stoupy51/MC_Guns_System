
#> mgs:v5.10.0/lobby/missions/refresh_vote
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/missions/vote_second
#

data modify storage mgs:temp _lv_shown set from storage mgs:lobby missions
function mgs:v5.10.0/lobby/missions/collect_options

# `data modify ... set` succeeds only when the value changes.
execute store success score #lv_new_options mgs.data run data modify storage mgs:temp _lv_shown.options set from storage mgs:lobby missions.options
execute store success score #lv_new_busy mgs.data run data modify storage mgs:temp _lv_shown.busy set from storage mgs:lobby missions.busy
execute if score #lv_new_options mgs.data matches 0 if score #lv_new_busy mgs.data matches 0 run return 0
function mgs:v5.10.0/lobby/missions/start_vote

