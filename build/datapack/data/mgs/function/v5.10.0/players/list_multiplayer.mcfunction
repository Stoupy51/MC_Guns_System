
#> mgs:v5.10.0/players/list_multiplayer
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/players/row_multiplayer
#			string in mgs:v5.10.0/multiplayer/show_setup
#

# The mode is set first, so append_self can colour by status.
data modify storage mgs:temp _plr_mode set value "multiplayer"
data modify storage mgs:temp _plr_iter set value []
execute as @a run function mgs:v5.10.0/players/append_self

# One row per player; stays open after a pick, Back returns to setup.
data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:["","👥 ",{translate:"mgs.manage_players",fallback:"Manage Players",color:"gold",bold:true}],body:[{type:"minecraft:plain_message",contents:{translate:"mgs.one_row_per_player_click_a_name_to_refresh",fallback:"One row per player, click a name to refresh",color:"gray"}}],actions:[],columns:4,pause:false,after_action:"none",exit_action:{label:["","◀ ",{translate:"mgs.back",fallback:"Back",color:"gray"}],tooltip:{translate:"mgs.return_to_setup",fallback:"Return to setup"},action:{"type": "run_command", "command": "/trigger mgs.player.config set 1700"}}}

execute if data storage mgs:temp _plr_iter[0] run function mgs:v5.10.0/players/list_iter

# multi_action needs at least one action.
execute unless data storage mgs:temp dialog.actions[0] run data modify storage mgs:temp dialog.actions append value {label:{translate:"mgs.no_players_online",fallback:"No players online",color:"red"},tooltip:{translate:"mgs.nobody_to_manage",fallback:"Nobody to manage"},action:{"type": "run_command", "command": "/trigger mgs.player.config set 1700"}}

function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

