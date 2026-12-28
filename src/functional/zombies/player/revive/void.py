""" Falling out of the world, and the Who's Who / solo QR saves for it. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....helpers import MGS_TAG
from ....helpers.text import Text
from ....helpers.titles import TitleTimes
from .shared import SOLO_QR_MAX, watch_teammate


# Functions
def write_void_deaths() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Instant elimination with no mannequin (falling out of the world): straight to bled-out spectator until the round ends.
	write_versioned_function("zombies/revive/full_death", f"""
# A doppelganger who rebought Who's Who leaves a new body, and forfeits the first one.
execute if entity @s[tag={ns}.ww_active] if score @s {ns}.zb.perk.whos_who matches 1 run function {ns}:v{version}/zombies/whos_who/forfeit

# A revive perk saves the player instead, checked before lose_all. Who's Who first (as in on_down): the body drops at a spawn;
# then solo Quick Revive with uses left: spend one and respawn at a spawn.
execute if score @s {ns}.zb.perk.whos_who matches 1 run return run function {ns}:v{version}/zombies/revive/void_revive_whos_who
execute store result score #zb_ingame_total {ns}.data if entity @a[scores={{{ns}.zb.in_game=1}}]
execute if entity @s[tag={ns}.perk.quick_revive] if score #zb_ingame_total {ns}.data matches ..1 unless score @s {ns}.zb.qr_uses matches {SOLO_QR_MAX}.. run return run function {ns}:v{version}/zombies/revive/void_revive_solo_qr

# Counts as a down and strips perks.
scoreboard players add @s {ns}.zb.downs 1
scoreboard players add @s {ns}.st.zb.downs 1
execute if entity @s[tag={ns}.ww_active] run return run function {ns}:v{version}/zombies/whos_who/back_to_body
function {ns}:v{version}/zombies/perks/lose_all

# No mannequin exists on this path.
scoreboard players set @s {ns}.zb.downed 0
scoreboard players set @s {ns}.zb.revive_p 0
tag @s remove {ns}.downed_spectator

# Respawned at round end.
gamemode spectator @s
{watch_teammate()}

{TitleTimes.BAD_NEWS.cmd()}
title @s title ["☠"]
title @s subtitle [{{"text":"You fell out of the world!","color":"gray"}}]
tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{Text.player(ns, "@s", side="zb", color="dark_red")},{{"text":" fell out of the world.","color":"gray"}}]
""")

	## Run as the falling player, perks intact: respawn at a safe spawn first, then the normal Who's Who down with the body there.
	## The doppelganger then moves 10+ blocks away.
	write_versioned_function("zombies/revive/void_revive_whos_who", f"""
gamemode adventure @s
function {ns}:v{version}/zombies/revive/respawn_near_player
execute at @s run function {ns}:v{version}/zombies/whos_who/on_down
""")

	## Run as the falling player, solo with uses left. Perks are still stripped, as on any down.
	write_versioned_function("zombies/revive/void_revive_solo_qr", f"""
function {ns}:v{version}/zombies/revive/spend_solo_qr

scoreboard players add @s {ns}.zb.downs 1
scoreboard players add @s {ns}.st.zb.downs 1
function {ns}:v{version}/zombies/perks/lose_all
scoreboard players set @s {ns}.zb.downed 0
scoreboard players set @s {ns}.zb.revive_p 0
tag @s remove {ns}.downed_spectator

gamemode adventure @s
function {ns}:v{version}/zombies/revive/respawn_near_player
execute if score @s {ns}.zb.perk.juggernog matches 1.. run attribute @s minecraft:max_health base set 40
execute unless score @s {ns}.zb.perk.juggernog matches 1.. run attribute @s minecraft:max_health base set 20
effect give @s minecraft:instant_health 1 10 true
scoreboard players set @s {ns}.stam_seen 0

{TitleTimes.EVENT.cmd()}
title @s title ["⚡"]
title @s subtitle [{{"text":"Quick Revive pulled you back from the void!","color":"aqua"}}]
tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{Text.player(ns, "@s", side="zb", color="aqua")},{{"text":" fell out, but Quick Revive pulled them back!","color":"gray"}}]
""")

