""" Watching a game without playing it.

A watcher's `in_game` is 2: a game addresses what it shows to `in_game=1..`, and what it decides to `in_game=1`.
They see through a player's eyes, sneak to go to the next one, or fly free. The dead of a Search & Destroy round share the camera.
"""
# Imports
from stewbeet import Mem, write_load_file, write_versioned_function

from ...config.catalogs import TRIG_WATCH_BASE, TRIG_WATCH_CAMERA
from ..helpers import MGS_TAG
from ..zombies.rewards.powerups.types import POWERUP_TYPES
from .queues import Queue, queues

# Constants
NO_ID: int = 2147483647
""" Above any `bs.id`. """
TEAMS: dict[str, str] = {"mp": "ffa", "zb": "zombies", "mi": "missions"}
""" The team a watcher joins, by score prefix: its color is what shows them the sidebar of the mode. """
GAMEMODES: dict[int, str] = {0: "survival", 1: "creative", 2: "adventure"}
""" Game modes by `playerGameType`; whoever came as a spectator stays one. """


# Functions
def write_watching() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_load_file(f"""
scoreboard objectives add {ns}.watch.id dummy
scoreboard objectives add {ns}.watch.follows dummy
""")
	write_versioned_function("player/tick", f"execute if entity @s[tag={ns}.watching] run function {ns}:v{version}/lobby/watch/tick")

	write_watch_camera()
	write_watch_upkeep()
	write_watch_leave()
	write_watch_menu()
	for queue in queues():
		write_watch_start(queue)
		write_watch_view(queue)


def write_watch_camera() -> None:
	""" Write `follow`, run as a spectator with everyone they may watch tagged `watch_seen`. It leaves `watched` on the one they see through. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	sneaking: str = f"predicate {ns}:v{version}/input/sneak"
	watched: str = f"@a[tag={ns}.watched,limit=1]"

	write_versioned_function("lobby/watch/follow", f"""
scoreboard players operation #watched {ns}.data = @s {ns}.watch.id
execute as @a[tag={ns}.watch_seen] if score @s bs.id = #watched {ns}.data run tag @s add {ns}.watched

# Once per press.
scoreboard players set #watch_press {ns}.data 0
execute if {sneaking} unless entity @s[tag={ns}.watch_sneaks] run scoreboard players set #watch_press {ns}.data 1
tag @s remove {ns}.watch_sneaks
execute if {sneaking} run tag @s add {ns}.watch_sneaks
execute if score #watch_press {ns}.data matches 1 run function {ns}:v{version}/lobby/watch/next

# At first, and when the one they watched is gone: the nearest.
execute unless entity @a[tag={ns}.watched] at @s run tag @p[tag={ns}.watch_seen] add {ns}.watched
scoreboard players operation @s {ns}.watch.id = {watched} bs.id

# Every tick, since sneaking leaves a camera. `spectate` ignores the one a player already has.
tag @s add {ns}.watcher
execute as {watched} run spectate @s @a[tag={ns}.watcher,limit=1]
tag @s remove {ns}.watcher
""")

	## By id, and back to the first after the last.
	write_versioned_function("lobby/watch/next", f"""
scoreboard players set #watch_first {ns}.data {NO_ID}
scoreboard players set #watch_next {ns}.data {NO_ID}
scoreboard players operation #watch_first {ns}.data < @a[tag={ns}.watch_seen] bs.id
execute as @a[tag={ns}.watch_seen] if score @s bs.id > #watched {ns}.data run scoreboard players operation #watch_next {ns}.data < @s bs.id
execute if score #watch_next {ns}.data matches {NO_ID} run scoreboard players operation #watch_next {ns}.data = #watch_first {ns}.data

tag @a remove {ns}.watched
execute as @a[tag={ns}.watch_seen] if score @s bs.id = #watch_next {ns}.data run tag @s add {ns}.watched
""")


def write_watch_upkeep() -> None:
	""" Write the tick of a watcher, which ends the watch once the game is over, once they play or once their game mode changes. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:v{Mem.ctx.project_version}/lobby/watch"
	plays: str = "\n".join(f"execute if score @s {queue.in_game} matches 1 run return run function {path}/stop" for queue in queues())
	watches: str = "\n".join(
		f"execute if score @s {queue.in_game} matches 2 {running(queue)} run return run function {path}/{queue.mode}/tick" for queue in queues()
	)
	write_versioned_function("lobby/watch/tick", f"""
# The game they joined has already given them its team.
{plays}
execute unless entity @s[gamemode=spectator] run team leave @s
execute unless entity @s[gamemode=spectator] run return run function {path}/stop

{watches}
function {path}/leave
""")

	## Leaves the place they came from in _home.
	stops: str = "\n".join(f"execute if score @s {queue.in_game} matches 2 run scoreboard players set @s {queue.in_game} 0" for queue in queues())
	write_versioned_function("lobby/watch/stop", f"""
data modify storage {ns}:temp _home set value {{}}
execute store result storage {ns}:temp _home.id int 1 run scoreboard players get @s bs.id
function {path}/recall with storage {ns}:temp _home

tag @s remove {ns}.watching
tag @s remove {ns}.watch_knows_key
tag @s remove {ns}.kc_viewer
{stops}
function {path}/power_up_bars
""")

	## A power-up already running shows its bar to whoever arrives, and takes it from whoever leaves.
	write_versioned_function("lobby/watch/power_up_bars", "\n".join(
		f"bossbar set {ns}:{powerup.bossbar_id} players @a[scores={{{ns}.zb.in_game=1..}}]" for powerup in POWERUP_TYPES.values() if powerup.bossbar_id
	))


def write_watch_leave() -> None:
	""" Write what a watcher left behind, and how they go back to it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:v{Mem.ctx.project_version}/lobby/watch"

	write_versioned_function("lobby/watch/remember", f"""
execute store result storage {ns}:temp _home.id int 1 run scoreboard players get @s bs.id
data modify storage {ns}:temp _home.x set from entity @s Pos[0]
data modify storage {ns}:temp _home.y set from entity @s Pos[1]
data modify storage {ns}:temp _home.z set from entity @s Pos[2]
data modify storage {ns}:temp _home.yaw set from entity @s Rotation[0]
data modify storage {ns}:temp _home.pitch set from entity @s Rotation[1]
data modify storage {ns}:temp _home.dimension set from entity @s Dimension
data modify storage {ns}:temp _home.gamemode set from entity @s playerGameType
function {path}/remember_as with storage {ns}:temp _home
""")
	write_versioned_function("lobby/watch/remember_as", f'$data modify storage {ns}:watch homes."$(id)" set from storage {ns}:temp _home')

	gamemodes: str = "\n".join(f"execute if score #home_mode {ns}.data matches {number} run gamemode {name} @s" for number, name in GAMEMODES.items())
	write_versioned_function("lobby/watch/leave", f"""
execute unless entity @s[tag={ns}.watching] run return 0
function {path}/stop
team leave @s
spectate
title @s actionbar ""

execute store result score #home_mode {ns}.data run data get storage {ns}:temp _home.gamemode
{gamemodes}
function {path}/go_home with storage {ns}:temp _home
""")
	write_versioned_function("lobby/watch/recall", f"""
$data modify storage {ns}:temp _home set from storage {ns}:watch homes."$(id)"
$data remove storage {ns}:watch homes."$(id)"
""")
	write_versioned_function("lobby/watch/go_home", "$execute in $(dimension) run tp @s $(x) $(y) $(z) $(yaw) $(pitch)")


def write_watch_menu() -> None:
	""" Write the buttons of the Player Settings dialog being built in `<ns>:temp dialog`, and the switch to a free camera. """
	ns: str = Mem.ctx.project_id

	def button(condition: str, emoji: str, label: str, tooltip: str, trigger: int) -> str:
		return (
			f"execute {condition} run data modify storage {ns}:temp dialog.actions append value "
			f'{{label:["","{emoji} ",{{text:"{label}",color:"aqua",bold:true}}],tooltip:{{text:"{tooltip}"}},'
			f'action:{{type:"run_command",command:"/trigger {ns}.player.config set {trigger}"}}}}'
		)

	watching: str = f"if entity @s[tag={ns}.watching]"
	write_versioned_function("lobby/watch/menu_buttons", "\n".join((
		*(
			button(can_watch(queue), "👁", f"Watch {queue.label}", "Follow the game in progress, without playing", TRIG_WATCH_BASE + queue.queue_id)
			for queue in queues()
		),
		button(f"{watching} if score @s {ns}.watch.follows matches 1", "🎥", "Free Camera", "Fly where you want", TRIG_WATCH_CAMERA),
		button(f"{watching} unless score @s {ns}.watch.follows matches 1", "👁", "Follow a Player", "See through a player's eyes", TRIG_WATCH_CAMERA),
		button(watching, "🏠", "Stop Watching", "Go back to where you were", TRIG_WATCH_BASE),
	)))

	write_versioned_function("lobby/watch/switch_camera", f"""
execute unless entity @s[tag={ns}.watching] run return 0
execute store success score @s {ns}.watch.follows unless score @s {ns}.watch.follows matches 1
execute if score @s {ns}.watch.follows matches 1 run return 0
spectate
title @s actionbar {{"text":"Free camera","color":"aqua"}}
""")


def write_watch_start(queue: Queue) -> None:
	""" Write how a player is told of a mode's game, and how they start to watch it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:v{Mem.ctx.project_version}/lobby/watch"
	players: str = f"@a[scores={{{queue.in_game}=1}}]"
	none_yet: str = f'run return run tellraw @s [{MGS_TAG},{{"text":"No {queue.label} game to watch.","color":"yellow"}}]'
	busy: str = "\n".join(
		f'execute if score @s {other.in_game} matches 1 run return run tellraw @s [{MGS_TAG},{{"text":"Leave your current game first!","color":"red"}}]'
		for other in queues()
	)
	others: str = "\n".join(f"scoreboard players set @s {other.in_game} 0" for other in queues() if other != queue)

	def chat_button(emoji: str, label: str, tooltip: str, trigger: int) -> str:
		return (
			'{"text":"","color":"aqua",'
			f'"click_event":{{"action":"run_command","command":"/trigger {ns}.player.config set {trigger}"}},'
			f'"hover_event":{{"action":"show_text","value":"{tooltip}"}},'
			f'"extra":["[{emoji} ",{{"text":"{label}"}},"]"]}}'
		)

	free_camera: str = chat_button("🎥", "Free camera", "Fly where you want, or go back to a player", TRIG_WATCH_CAMERA)
	stop: str = chat_button("🏠", "Stop", "Go back to where you were", TRIG_WATCH_BASE)
	write_versioned_function(f"lobby/watch/{queue.mode}/join", f"""
{busy}
execute unless entity {players} {none_yet}
execute if data storage {ns}:{queue.mode} game{{state:"lobby"}} {none_yet}

execute unless entity @s[tag={ns}.watching] run function {path}/remember
{others}
scoreboard players set @s {queue.in_game} 2
scoreboard players set @s {ns}.watch.id 0
scoreboard players set @s {ns}.watch.follows 1
tag @s add {ns}.watching
team join {ns}.{TEAMS[queue.prefix]} @s
gamemode spectator @s
function {path}/power_up_bars

tellraw {players} [{MGS_TAG},{{"selector":"@s"}},{{"text":" is watching the game.","color":"gray"}}]
tellraw @s ["",{MGS_TAG},{{"text":"Watching {queue.label}  ","color":"green"}},{free_camera},"  ",{stop}]
""")

	watch: str = chat_button("👁", "Watch", "Follow the game, without playing", TRIG_WATCH_BASE + queue.queue_id)
	write_versioned_function(f"lobby/watch/{queue.mode}/invite", f"""
execute {can_watch(queue)} run tellraw @s ["",{MGS_TAG},{{"text":"{queue.label} in progress on ","color":"gray"}},{{"storage":"{ns}:{queue.mode}","nbt":"game.map.name","interpret":true,"color":"gold"}},"  ",{watch}]
""")
	invite: str = f"function {path}/{queue.mode}/invite"
	write_versioned_function(f"{queue.mode}/end_prep", f"execute as @a run {invite}")
	write_versioned_function(f"lobby/{queue.mode}/leave", invite)
	write_versioned_function("lobby/welcome", invite)


def write_watch_view(queue: Queue) -> None:
	""" Write what each tick shows a watcher of a mode: the eyes of a player, and on the action bar what that player's own screen tells them. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:v{Mem.ctx.project_version}/lobby/watch"
	watched: str = f"@a[tag={ns}.watched,limit=1]"

	write_versioned_function(f"lobby/watch/{queue.mode}/tick", f"""
execute unless score @s {ns}.watch.follows matches 1 run return 0
tag @a[scores={{{queue.in_game}=1}},gamemode=!spectator] add {ns}.watch_seen
execute unless entity @a[tag={ns}.watch_seen] run return 0
function {path}/follow
execute if score #watch_press {ns}.data matches 1 run tag @s add {ns}.watch_knows_key

scoreboard players operation #watch_phase {ns}.data = #total_tick {ns}.data
scoreboard players operation #watch_phase {ns}.data %= #4 {ns}.data
execute if score #watch_phase {ns}.data matches 0 run function {path}/{queue.mode}/show
tag @a remove {ns}.watched
tag @a remove {ns}.watch_seen
""")

	def score(objective: str, color: str = "white") -> str:
		return f'{{score:{{name:"{watched}",objective:"{ns}.{objective}"}},color:"{color}"}}'

	stats: dict[str, str] = {
		"mp": f'"⚔ ",{score("mp.kills")},"  ☠ ",{score("mp.deaths")}',
		"zb": f'{score("zb.points", "yellow")},{{text:" points",color:"yellow"}}',
		"mi": f'"⚔ ",{score("mi.kills")}',
	}
	write_versioned_function(f"lobby/watch/{queue.mode}/show", f"""
data modify storage {ns}:temp watch_bar set value ["",{{selector:"{watched}"}},"   ",{stats[queue.prefix]},"   ❤ ",{score("health", "red")}]
execute if items entity {watched} weapon.mainhand *[custom_data~{{{ns}:{{gun:true}}}}] run data modify storage {ns}:temp watch_bar append value ["   ",{{entity:"{watched}",nbt:'SelectedItem.components."minecraft:item_name"',interpret:true}}," ",{score("remaining_bullets")},{{text:"/",color:"gray"}},{score("reserve_ammo")}]
execute store result score #watch_choice {ns}.data if entity @a[tag={ns}.watch_seen]
execute if score #watch_choice {ns}.data matches 2.. unless entity @s[tag={ns}.watch_knows_key] run data modify storage {ns}:temp watch_bar append value ["     ",{{keybind:"key.sneak",color:"yellow"}},{{text:"  next player",color:"gray"}}]
title @s actionbar {{"storage":"{ns}:temp","nbt":"watch_bar","interpret":true}}
""")


def running(queue: Queue) -> str:
	""" Conditions met while a mode has a game to watch. """
	return f'if entity @a[scores={{{queue.in_game}=1}}] unless data storage {Mem.ctx.project_id}:{queue.mode} game{{state:"lobby"}}'


def can_watch(queue: Queue) -> str:
	""" Conditions met by whoever plays nothing, does not watch this mode yet, and could. """
	idle: str = " ".join(f"unless score @s {other.in_game} matches 1" for other in queues())
	return f"{idle} unless score @s {queue.in_game} matches 2 {running(queue)}"

