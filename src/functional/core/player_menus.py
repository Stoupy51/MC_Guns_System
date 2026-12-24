""" Player/team management menus, shared across multiplayer, zombies and missions.

Admins open a "Manage Players" dialog from each mode's setup menu; it renders one row per online player, with that mode's assignment buttons.
Players are independent of a game until assigned here (or via self-service "+ Join"): assignment sets the mode's *.in_game flag plus the vanilla team, and runs the late-join flow if a game is already live.

A player is targeted from a dialog button via their Bookshelf SUID (`bs.id`): a run_command button
runs as the clicker, so it wraps the action in `execute as @a[scores={bs.id=<N>}] run ...`.

"""
# Imports
import json

from stewbeet import Mem, write_versioned_function

from ..helpers.dialogs import Dialogs
from ..helpers.lifecycle import GameLifecycle


# Functions
def write_player_menus() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Appends the bs.id, real name and status colour of @s; needs _plr_mode set first.
	write_versioned_function("players/append_self", f"""
data modify storage {ns}:temp _plr_entry set value {{color:"gray",name:"???"}}
execute store result storage {ns}:temp _plr_entry.id int 1 run scoreboard players get @s bs.id
execute if data storage {ns}:temp {{_plr_mode:"multiplayer"}} if score @s {ns}.mp.team matches 1 run data modify storage {ns}:temp _plr_entry.color set value "red"
execute if data storage {ns}:temp {{_plr_mode:"multiplayer"}} if score @s {ns}.mp.team matches 2 run data modify storage {ns}:temp _plr_entry.color set value "blue"
execute if data storage {ns}:temp {{_plr_mode:"zombies"}} if score @s {ns}.zb.in_game matches 1 run data modify storage {ns}:temp _plr_entry.color set value "green"
execute if data storage {ns}:temp {{_plr_mode:"missions"}} if score @s {ns}.mi.in_game matches 1 run data modify storage {ns}:temp _plr_entry.color set value "green"

function {ns}:v{version}/players/read_name
data modify storage {ns}:temp _plr_entry.name set from storage {ns}:temp _name

data modify storage {ns}:temp _plr_iter append from storage {ns}:temp _plr_entry
""")

	# Dialog labels do not resolve selector components, so the name is baked in: an invisible probe's head gets @s's profile, and the name is read back into `{ns}:temp _name`.
	write_versioned_function("players/read_name", f"""
execute at @s run summon armor_stand ~ ~ ~ {{Tags:["{ns}_name_probe"],Invisible:1b,NoGravity:1b}}
loot replace entity @e[type=armor_stand,tag={ns}_name_probe,limit=1] armor.head loot {ns}:get_username
data modify storage {ns}:temp _name set from entity @e[type=armor_stand,tag={ns}_name_probe,limit=1] equipment.head.components."minecraft:profile".name
kill @e[type=armor_stand,tag={ns}_name_probe]
""")

	# Pop one entry, add the mode, append its button, recurse (as shared/maps/select_iter).
	write_versioned_function("players/list_iter", f"""
execute unless data storage {ns}:temp _plr_iter[0] run return fail

data modify storage {ns}:temp _plr_entry set from storage {ns}:temp _plr_iter[0]
data modify storage {ns}:temp _plr_entry.mode set from storage {ns}:temp _plr_mode

function {ns}:v{version}/players/list_entry with storage {ns}:temp _plr_entry

data remove storage {ns}:temp _plr_iter[0]
execute if data storage {ns}:temp _plr_iter[0] run function {ns}:v{version}/players/list_iter
""")

	# Macro {id, name, color, mode}: the mode's row builder.
	write_versioned_function("players/list_entry", f"""
$function {ns}:v{version}/players/row_$(mode) {{id:$(id),name:"$(name)",color:"$(color)"}}
""")

	# One button per grid cell, so assigning is one click; the name button reopens the list to refresh colours.
	# Buttons per row must equal the dialog's `columns` in list_body below.
	name_btn: str = f'{{label:{{text:"$(name)",color:"$(color)"}},tooltip:{{text:"Refresh the list"}},action:{{type:"run_command",command:"/function {ns}:v{version}/players/list_%MODE%"}}}}'

	def action_btn(label: str, color: str, tooltip: str, fn: str) -> str:
		""" A row button that redirects onto the target player via their SUID (it runs as the clicker). """
		return (
			f'{{label:{{text:"{label}",color:"{color}"}},tooltip:{{text:"{tooltip}"}},action:{{type:"run_command",'
			f'command:"/execute as @a[scores={{bs.id=$(id)}}] run function {ns}:v{version}/players/{fn}"}}}}'
		)

	rows: dict[str, list[str]] = {
		"multiplayer": [
			action_btn("Red", "red", "Move to Red team", "mp_to_red"),
			action_btn("Blue", "blue", "Move to Blue team", "mp_to_blue"),
			action_btn("Remove", "gray", "Remove from the game (spectator)", "mp_remove"),
		],
		"zombies": [
			action_btn("Join", "green", "Add to the zombies game", "zb_join"),
			action_btn("Remove", "gray", "Remove from the game (spectator)", "zb_remove"),
		],
		"missions": [
			action_btn("Join", "green", "Add to the mission", "mi_join"),
			action_btn("Remove", "gray", "Remove from the game (spectator)", "mi_remove"),
		],
	}
	for mode, buttons in rows.items():
		write_versioned_function(f"players/row_{mode}", "\n".join(
			f"$data modify storage {ns}:temp dialog.actions append value {b}"
			for b in [name_btn.replace("%MODE%", mode), *buttons]
		))

	# Per mode, only the mode, title colour and Back target differ.
	list_body: str = f"""
# The mode is set first, so append_self can colour by status.
data modify storage {ns}:temp _plr_mode set value "%MODE%"
data modify storage {ns}:temp _plr_iter set value []
execute as @a run function {ns}:v{version}/players/append_self

# One row per player; stays open after a pick, Back returns to setup.
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:["","👥 ",{{text:"Manage Players",color:"%COLOR%",bold:true}}],body:[{{type:"minecraft:plain_message",contents:{{text:"One row per player, click a name to refresh",color:"gray"}}}}],actions:[],columns:%COLUMNS%,pause:false,after_action:"none",exit_action:{{label:["","◀ ",{{text:"Back",color:"gray"}}],tooltip:{{text:"Return to setup"}},action:%BACK%}}}}

execute if data storage {ns}:temp _plr_iter[0] run function {ns}:v{version}/players/list_iter

# multi_action needs at least one action.
execute unless data storage {ns}:temp dialog.actions[0] run data modify storage {ns}:temp dialog.actions append value {{label:{{text:"No players online",color:"red"}},tooltip:{{text:"Nobody to manage"}},action:%BACK%}}

function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
"""
	# columns == buttons per row of that mode's row builder.
	for mode, color, columns in [("multiplayer", "gold", 4), ("zombies", "dark_green", 3), ("missions", "aqua", 3)]:
		write_versioned_function(f"players/list_{mode}", list_body
			.replace("%MODE%", mode).replace("%COLOR%", color)
			.replace("%BACK%", json.dumps(Dialogs.open_action(f"{mode}/setup"))).replace("%COLUMNS%", str(columns)))

	def late_join_line(mode: str, prefix: str) -> str:
		""" The mode's late-join flow, for a target who is not in the game under way. """
		return (
			f'execute unless score @s {ns}.{prefix}.in_game matches 1 unless data storage {ns}:{mode} game{{state:"lobby"}} '
			f'unless data storage {ns}:{mode} game{{state:"ended"}} run function {ns}:v{version}/{mode}/join_game'
		)

	# Run as the target. In a live game the late-join flow runs first, then the chosen team overrides its auto-assign.
	for team_id, side in enumerate(("red", "blue"), start=1):
		write_versioned_function(f"players/mp_to_{side}", f"""
{GameLifecycle.other_mode_guard_lines(ns, "mp")}
{late_join_line("multiplayer", "mp")}

# Free For All has no sides.
execute if data storage {ns}:multiplayer game{{gamemode:"ffa"}} unless data storage {ns}:multiplayer game{{state:"lobby"}} run return 1
scoreboard players set @s {ns}.mp.in_game 1
scoreboard players set @s {ns}.mp.team {team_id}
team join {ns}.{side} @s
tellraw @s ["",{{"text":"Assigned to ","color":"white"}},{{"text":"{side.capitalize()} Team","color":"{side}","bold":true}}]
""")

	## Everyone online but the players of the other modes.
	write_versioned_function("players/mp_auto", f"""
execute as @a[sort=random] unless score @s {ns}.zb.in_game matches 1 unless score @s {ns}.mi.in_game matches 1 run function {ns}:v{version}/players/mp_auto_one
""")
	write_versioned_function("players/mp_auto_one", f"""
{late_join_line("multiplayer", "mp")}
function {ns}:v{version}/multiplayer/auto_assign_team
""")

	## Removing someone from a game under way undoes what it did to them first, a preparation's freeze and a perk's health included.
	write_versioned_function("players/mp_remove", f"""
execute unless data storage {ns}:multiplayer game{{state:"lobby"}} if score @s {ns}.mp.in_game matches 1 run function {ns}:v{version}/multiplayer/reset_player
scoreboard players set @s {ns}.mp.team 0
scoreboard players set @s {ns}.mp.in_game 0
scoreboard players set @s {ns}.lobby.queue 0
team leave @s
execute if data storage {ns}:multiplayer game{{state:"active"}} run function {ns}:v{version}/lobby/watch/multiplayer/join
tellraw @s [{{"text":"Removed from the game","color":"gray"}}]
""")

	write_versioned_function("players/zb_join", f"""
{GameLifecycle.other_mode_guard_lines(ns, "zb")}
{late_join_line("zombies", "zb")}
scoreboard players set @s {ns}.zb.in_game 1
team join {ns}.zombies @s
tellraw @s ["",{{"text":"Joined the ","color":"white"}},{{"text":"Zombies game","color":"dark_green","bold":true}}]
""")

	write_versioned_function("players/zb_remove", f"""
execute unless data storage {ns}:zombies game{{state:"lobby"}} if score @s {ns}.zb.in_game matches 1 run function {ns}:v{version}/zombies/reset_player
scoreboard players set @s {ns}.zb.in_game 0
scoreboard players set @s {ns}.lobby.queue 0
team leave @s
execute if data storage {ns}:zombies game{{state:"active"}} run function {ns}:v{version}/lobby/watch/zombies/join
tellraw @s [{{"text":"Removed from the zombies game","color":"gray"}}]
""")

	write_versioned_function("players/mi_join", f"""
{GameLifecycle.other_mode_guard_lines(ns, "mi")}
{late_join_line("missions", "mi")}
scoreboard players set @s {ns}.mi.in_game 1
scoreboard players set @s {ns}.mp.team 1
team join {ns}.missions @s
tellraw @s ["",{{"text":"Joined the ","color":"white"}},{{"text":"Mission","color":"aqua","bold":true}}]
""")

	write_versioned_function("players/mi_remove", f"""
execute unless data storage {ns}:missions game{{state:"lobby"}} if score @s {ns}.mi.in_game matches 1 run function {ns}:v{version}/missions/reset_player
scoreboard players set @s {ns}.mi.in_game 0
scoreboard players set @s {ns}.mp.team 0
scoreboard players set @s {ns}.lobby.queue 0
team leave @s
execute if data storage {ns}:missions game{{state:"active"}} run function {ns}:v{version}/lobby/watch/missions/join
tellraw @s [{{"text":"Removed from the mission","color":"gray"}}]
""")

