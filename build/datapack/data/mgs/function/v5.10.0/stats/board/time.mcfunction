
#> mgs:v5.10.0/stats/board/time
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/refresh_listed with storage mgs:temp _st_one
#			mgs:v5.10.0/stats/board/levels {uuid:$(uuid)}
#			mgs:v5.10.0/stats/board/time_next with storage mgs:temp _lb_one
#			mgs:v5.10.0/stats/admin/reset_name {uuid:$(uuid)}
#
# @args		uuid (unknown)
#

scoreboard players set #lb_desc mgs.data 1
scoreboard players set #lb_new mgs.data 0
$execute store result score #lb_v mgs.data run data get storage mgs:stats players."$(uuid)".zb.time
scoreboard players operation #lb_new mgs.data += #lb_v mgs.data
$execute store result score #lb_v mgs.data run data get storage mgs:stats players."$(uuid)".mp.time
scoreboard players operation #lb_new mgs.data += #lb_v mgs.data
$execute store result score #lb_v mgs.data run data get storage mgs:stats players."$(uuid)".mi.time
scoreboard players operation #lb_new mgs.data += #lb_v mgs.data
data modify storage mgs:temp _lb set value {path:"time",entry:{}}
$data modify storage mgs:temp _lb.match.uuid set value $(uuid)
data modify storage mgs:temp _lb.entry.uuid set from storage mgs:temp _lb.match.uuid
execute store result storage mgs:temp _lb.value int 1 store result storage mgs:temp _lb.entry.value int 1 run scoreboard players get #lb_new mgs.data
function mgs:v5.10.0/stats/board/insert with storage mgs:temp _lb

