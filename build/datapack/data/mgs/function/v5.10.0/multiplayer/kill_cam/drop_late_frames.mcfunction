
#> mgs:v5.10.0/multiplayer/kill_cam/drop_late_frames
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/kill_cam/drop_late_frames
#			mgs:v5.10.0/multiplayer/kill_cam/start
#

execute store result score #kc_t mgs.data run data get storage mgs:kill_cam frames[-1].t
execute unless score #kc_t mgs.data > #kc_limit mgs.data run return 0
data remove storage mgs:kill_cam frames[-1]
execute if data storage mgs:kill_cam frames[0] run function mgs:v5.10.0/multiplayer/kill_cam/drop_late_frames

