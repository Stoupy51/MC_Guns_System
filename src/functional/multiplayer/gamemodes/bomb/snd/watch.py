""" What the dead of a Search & Destroy round see: through a living teammate, as in Call of Duty, never a free camera that would give the enemies away. """
# Imports
from ...base import GameModeVariant

# Constants
NO_ID: int = 2147483647
""" Above any `bs.id`. """


# Classes
class SndWatch:
	""" The camera of the dead, and the key that takes it to the next teammate. """

	# Functions
	@staticmethod
	def write(variant: GameModeVariant) -> None:
		""" Write `watch`, `watch_next` and `show_watched`. """
		ns, version = variant.ns, variant.version
		here: str = f"{ns}:v{version}/multiplayer/gamemodes/snd"
		sneaking: str = f"predicate {ns}:v{version}/input/sneak"
		alive: str = "gamemode=!spectator"

		## Run every tick as each dead player, at them. They stand where the one they watch does, who is thus the nearest.
		variant.sub("watch", f"""
execute if score @s {ns}.mp.team matches 1 run tag @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=1}},{alive}] add {ns}.snd_mate
execute if score @s {ns}.mp.team matches 2 run tag @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=2}},{alive}] add {ns}.snd_mate

# Nobody left to inform: the dead fly free.
execute unless entity @a[tag={ns}.snd_mate] run return 0
execute store result score #snd_mates {ns}.data if entity @a[tag={ns}.snd_mate]

# Once per press.
execute if score #snd_mates {ns}.data matches 2.. if {sneaking} unless entity @s[tag={ns}.snd_sneaks] run function {here}/watch_next
tag @s remove {ns}.snd_sneaks
execute if {sneaking} run tag @s add {ns}.snd_sneaks

# Every tick, since sneaking leaves a camera. `spectate` ignores the one a player already has.
execute at @s run spectate @p[tag={ns}.snd_mate] @s
execute if score #snd_sb_tick {ns}.data matches 0 at @s run function {here}/show_watched
tag @a remove {ns}.snd_mate
""")

		## By id, and back to the first after the last.
		variant.sub("watch_next", f"""
scoreboard players operation #snd_watched {ns}.data = @p[tag={ns}.snd_mate] bs.id
scoreboard players set #snd_first {ns}.data {NO_ID}
scoreboard players set #snd_next {ns}.data {NO_ID}
scoreboard players operation #snd_first {ns}.data < @a[tag={ns}.snd_mate] bs.id
execute as @a[tag={ns}.snd_mate] if score @s bs.id > #snd_watched {ns}.data run scoreboard players operation #snd_next {ns}.data < @s bs.id
execute if score #snd_next {ns}.data matches {NO_ID} run scoreboard players operation #snd_next {ns}.data = #snd_first {ns}.data

tag @s add {ns}.snd_watcher
execute as @a[tag={ns}.snd_mate] if score @s bs.id = #snd_next {ns}.data run spectate @s @a[tag={ns}.snd_watcher,limit=1]
tag @s remove {ns}.snd_watcher
execute at @s run function {here}/show_watched
""")

		variant.sub("show_watched", f"""
execute if score #snd_mates {ns}.data matches 1 run title @s actionbar [{{"text":"Watching ","color":"gray"}},{{"selector":"@p[tag={ns}.snd_mate]"}}]
execute if score #snd_mates {ns}.data matches 2.. run title @s actionbar [{{"text":"Watching ","color":"gray"}},{{"selector":"@p[tag={ns}.snd_mate]"}},"     ",{{"keybind":"key.sneak","color":"yellow"}},{{"text":"  next teammate","color":"gray"}}]
""")

