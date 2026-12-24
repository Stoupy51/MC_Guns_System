""" What the dead of a Search & Destroy round see: through a living teammate, as in Call of Duty, never a free camera that would give the enemies away. """
# Imports
from ...base import GameModeVariant


# Classes
class SndWatch:
	""" The camera of the dead, which `lobby/watch/follow` moves from teammate to teammate. """

	# Functions
	@staticmethod
	def write(variant: GameModeVariant) -> None:
		""" Write `watch` and `show_watched`. """
		ns, version = variant.ns, variant.version
		here: str = f"{ns}:v{version}/multiplayer/gamemodes/snd"
		watched: str = f'{{"text":"Watching ","color":"gray"}},{{"selector":"@a[tag={ns}.watched,limit=1]"}}'

		## Run every tick as each dead player.
		variant.sub("watch", f"""
execute if score @s {ns}.mp.team matches 1 run tag @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=1}},gamemode=!spectator] add {ns}.watch_seen
execute if score @s {ns}.mp.team matches 2 run tag @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=2}},gamemode=!spectator] add {ns}.watch_seen

# Nobody left to inform: the dead fly free.
execute unless entity @a[tag={ns}.watch_seen] run return 0
function {ns}:v{version}/lobby/watch/follow
execute if score #snd_sb_tick {ns}.data matches 0 run scoreboard players set #watch_press {ns}.data 1
execute if score #watch_press {ns}.data matches 1 run function {here}/show_watched
tag @a remove {ns}.watched
tag @a remove {ns}.watch_seen
""")

		variant.sub("show_watched", f"""
execute store result score #snd_mates {ns}.data if entity @a[tag={ns}.watch_seen]
execute if score #snd_mates {ns}.data matches 1 run title @s actionbar [{watched}]
execute if score #snd_mates {ns}.data matches 2.. run title @s actionbar [{watched},"     ",{{"keybind":"key.sneak","color":"yellow"}},{{"text":"  next teammate","color":"gray"}}]
""")

