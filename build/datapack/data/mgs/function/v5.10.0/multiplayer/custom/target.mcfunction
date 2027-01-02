
#> mgs:v5.10.0/multiplayer/custom/target
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/open {base:80000}
#			mgs:v5.10.0/multiplayer/custom/select {base:10000}
#			mgs:v5.10.0/multiplayer/custom/delete {base:40000}
#			mgs:v5.10.0/multiplayer/custom/toggle_favorite {base:20000}
#			mgs:v5.10.0/multiplayer/custom/like {base:30000}
#			mgs:v5.10.0/multiplayer/custom/toggle_visibility {base:50000}
#			mgs:v5.10.0/multiplayer/custom/set_default {base:60000}
#			mgs:v5.10.0/multiplayer/custom/edit {base:70000}
#
# @args		base (int)
#

scoreboard players operation #loadout_id mgs.data = @s mgs.player.config
$scoreboard players remove #loadout_id mgs.data $(base)
execute store result storage mgs:temp _target.id int 1 run scoreboard players get #loadout_id mgs.data
execute store result storage mgs:temp _target.pid int 1 run scoreboard players get @s mgs.mp.pid
function mgs:v5.10.0/multiplayer/custom/find with storage mgs:temp _target

execute store result score #entry_owner mgs.data run data get storage mgs:temp _loadout.owner_pid
execute if data storage mgs:temp _loadout if score #entry_owner mgs.data = @s mgs.mp.pid run return 2
execute if data storage mgs:temp _loadout{public:1b} run return 1
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.this_loadout_is_gone_or_private","fallback":"This loadout is gone or private.","color":"red"}]
return fail

