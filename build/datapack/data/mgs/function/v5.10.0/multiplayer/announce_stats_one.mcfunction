
#> mgs:v5.10.0/multiplayer/announce_stats_one
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/announce_stats_iter [ as @a[tag=mgs.stat_cand] ]
#

# Run as the highest-scoring player not yet announced.
scoreboard players set #stat_found mgs.data 1
scoreboard players add #stat_rank mgs.data 1
tag @s remove mgs.stat_cand

execute store result storage mgs:temp _rank.place int 1 run scoreboard players get #stat_rank mgs.data
execute store result storage mgs:temp _rank.n0 int 1 run scoreboard players get @s mgs.mp.kills
execute store result storage mgs:temp _rank.n1 int 1 run scoreboard players get @s mgs.mp.deaths
execute store result storage mgs:temp _rank.n2 int 1 run scoreboard players get @s mgs.mp.xp_session
function mgs:v5.10.0/multiplayer/announce_stats_say with storage mgs:temp _rank

