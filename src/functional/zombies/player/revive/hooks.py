""" Resetting revive state on game start and stop. """
# Imports
from stewbeet import Mem, write_versioned_function


# Functions
def write_revive_hooks() -> None:
	ns: str = Mem.ctx.project_id

	# Someone new to the mode has no downed score, and one without it counts as nobody alive.
	for function, players in (("zombies/start", "@a"), ("zombies/join_game", "@s"), ("zombies/reset_player", "@s")):
		write_versioned_function(function, f"""
scoreboard players set {players} {ns}.zb.downed 0
scoreboard players set {players} {ns}.zb.bleed 0
scoreboard players set {players} {ns}.zb.revive_p 0
scoreboard players set {players} {ns}.zb.qr_uses 0
scoreboard players set {players} {ns}.zb.downed_id 0
tag {players} remove {ns}.downed_spectator
tag {players} remove {ns}.zb_qr_armed
""")

	for function in ("zombies/start", "zombies/stop"):
		write_versioned_function(function, f"""
scoreboard players set #downed_id_next {ns}.data 0
kill @e[tag={ns}.downed_mannequin]
kill @e[tag={ns}.downed_hud]
kill @e[tag={ns}.downed_cam]
kill @e[tag={ns}.tombstone]
data modify storage {ns}:zombies tombstone_inv set value {{}}
""")

