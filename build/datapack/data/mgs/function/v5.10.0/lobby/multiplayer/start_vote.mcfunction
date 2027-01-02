
#> mgs:v5.10.0/lobby/multiplayer/start_vote
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/multiplayer/open_vote
#			mgs:v5.10.0/lobby/multiplayer/refresh_vote
#

scoreboard players set #lv_mp_round mgs.data 0
execute if score #lv_slots mgs.data matches 0 run return run title @a[scores={mgs.lobby.queue=1},tag=!mgs.watching] actionbar {"translate":"mgs.no_multiplayer_map_is_ready_to_play","fallback":"No Multiplayer map is ready to play.","color":"red"}

scoreboard players operation #lv_mp_slots mgs.data = #lv_slots mgs.data
scoreboard players set #lv_mp_round mgs.data 1
scoreboard players set #lv_mp_timer mgs.data 400
function mgs:v5.10.0/lobby/multiplayer/begin_round

