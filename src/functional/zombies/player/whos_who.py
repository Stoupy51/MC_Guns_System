""" Who's Who: instead of going down, the owner plays on as a doppelganger with a knife and pistol.

The body drops as a normal revivable mannequin, so the shared revive core handles detection, progress, HUD and Quick Revive.
On revive the owner gets their inventory and perks back minus Who's Who; if the body bleeds out, the doppelganger keeps only the pistol.
A doppelganger who goes down is back in that body, downed like anyone else, for the time it has left. Works solo, and outranks solo Quick Revive and Tombstone.

The owner is tagged ww_active as long as their body waits: a normal alive player at first, then zb.downed once the doppelganger is gone.
The body link, bleed and revive progress use the owner's normal scores, so the revive core works unchanged.
"""
# Imports
from stewbeet import McFunction, Mem, write_load_file, write_versioned_function

from ...core.feedback import ZombiesFeedback
from ...helpers import MGS_TAG
from ...helpers.text import Text
from ...helpers.titles import TitleTimes
from ...progression import Xp
from ..machines.perks.definitions import PERK_DEFINITIONS
from .revive.shared import BLEED_OUT_TICKS, FALL_TICKS, revive_body_detect, revive_body_progress


# Functions
def generate_whos_who() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	# Who's Who never gives itself back (Black Ops rule).
	perk_ids: list[str] = [pid for pid in PERK_DEFINITIONS if pid != "whos_who"]

	# Only an active Quick Revive is snapshotted: score 1 can also mean "solo uses exhausted".
	ww_snapshot: str = "\n".join(
		f"execute store success score @s {ns}.zb.wwp.{pid} if entity @s[tag={ns}.perk.quick_revive]"
		if pid == "quick_revive"
		else f"scoreboard players operation @s {ns}.zb.wwp.{pid} = @s {ns}.zb.perk.{pid}"
		for pid in perk_ids
	)
	ww_clear: str = "\n".join(f"scoreboard players set @s {ns}.zb.wwp.{pid} 0" for pid in perk_ids)
	ww_restore: McFunction = ""
	for pid in perk_ids:
		# reapply/<pid> (no chat, jingle or XP) is generated in perks/tombstone.
		reapply: str = f"execute if score @s {ns}.zb.wwp.{pid} matches 1 run function {ns}:v{version}/zombies/perks/reapply/{pid}" if PERK_DEFINITIONS[pid].commands else ""
		ww_restore += f"""
execute if score @s {ns}.zb.wwp.{pid} matches 1 run scoreboard players set @s {ns}.zb.perk.{pid} 1
{reapply}
"""

	write_load_file("\n".join(f"scoreboard objectives add {ns}.zb.wwp.{pid} dummy" for pid in perk_ids))

	# Run from revive/on_down as the player; replaces the down entirely.
	write_versioned_function("zombies/whos_who/on_down", f"""
# Before anything is stripped.
{ww_snapshot}

scoreboard players add #downed_id_next {ns}.data 1
scoreboard players operation @s {ns}.zb.downed_id = #downed_id_next {ns}.data
execute store result storage {ns}:temp _ww_id.id int 1 run scoreboard players get @s {ns}.zb.downed_id
# The bullets of the held gun live in the scores, which the pistol takes over.
function {ns}:v{version}/ammo/update_old_weapon
function {ns}:v{version}/zombies/whos_who/snapshot_inv with storage {ns}:temp _ww_id

# The same revivable mannequin and HUD as a normal down.
function {ns}:v{version}/zombies/revive/spawn_downed_body

function {ns}:v{version}/zombies/perks/lose_all

# Only the starting knife and pistol kit.
clear @s
gamemode adventure @s
function {ns}:v{version}/zombies/inventory/give_respawn_loadout

# At the unlocked player spawn nearest the body but at least 10 blocks away (else the nearest one).
tag @s add {ns}.spawn_pending
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
scoreboard players set #has_candidate {ns}.data 0
execute as @e[type=minecraft:mannequin,tag={ns}.downed_mannequin,predicate={ns}:v{version}/zombies/revive/downed_id_match] at @s store success score #has_candidate {ns}.data run tag @n[tag={ns}.spawn_point,tag={ns}.spawn_zb_player,tag={ns}.spawn_unlocked,distance=10..] add {ns}.spawn_candidate
execute if score #has_candidate {ns}.data matches 0 as @e[type=minecraft:mannequin,tag={ns}.downed_mannequin,predicate={ns}:v{version}/zombies/revive/downed_id_match] at @s run tag @n[tag={ns}.spawn_point,tag={ns}.spawn_zb_player,tag={ns}.spawn_unlocked] add {ns}.spawn_candidate
execute as @n[tag={ns}.spawn_candidate] run function {ns}:v{version}/shared/tp_to_spawn {{mode:"zombies"}}
tag @e[tag={ns}.spawn_candidate] remove {ns}.spawn_candidate
tag @a[tag={ns}.spawn_pending] remove {ns}.spawn_pending

# A second of grace: the shot that put them down may still have pellets to fire, and their health only comes back next tick.
effect give @s minecraft:resistance 1 4 true

tag @s add {ns}.ww_active
scoreboard players set @s {ns}.zb.bleed {BLEED_OUT_TICKS}
scoreboard players set @s {ns}.zb.revive_p 0

{TitleTimes.EVENT.cmd()}
title @s title ["👥"]
title @s subtitle [{{"text":"Who's Who: revive your body, or fight on!","color":"dark_aqua"}}]
tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{Text.player(ns, "@s", side="zb", color="aqua")},{{"text":" went down but plays on as a doppelganger!","color":"gray"}}]
""")

	write_versioned_function("zombies/whos_who/snapshot_inv", f"""
$data modify storage {ns}:zombies ww_inv."$(id)" set from entity @s Inventory
""")

	write_versioned_function("zombies/whos_who/load_snapshot", f"""
$data modify storage {ns}:temp _restore.items set from storage {ns}:zombies ww_inv."$(id)"
$data remove storage {ns}:zombies ww_inv."$(id)"
""")

	# Bleed out or forfeit: nothing recovered.
	write_versioned_function("zombies/whos_who/discard_snapshot", f"""
$data remove storage {ns}:zombies ww_inv."$(id)"
""")

	## Run as a doppelganger who goes down, the body still waiting.
	write_versioned_function("zombies/whos_who/back_to_body", f"""
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id

# Already behind the body: the fall is for a camera that leaves the player's eyes.
scoreboard players set @e[tag={ns}.downed_cam,predicate={ns}:v{version}/zombies/revive/downed_id_match] {ns}.data {FALL_TICKS}
execute at @n[tag={ns}.downed_mannequin,predicate={ns}:v{version}/zombies/revive/downed_id_match] run tp @s ~ ~ ~
execute at @s run function {ns}:v{version}/zombies/revive/lie_down
title @s subtitle [{{"text":"Back in your body! You can be revived.","color":"gray"}}]
""")

	# Run as each owner whose doppelganger is alive: once they are down, revive/downed_tick looks after the body.
	write_versioned_function("zombies/whos_who/tick", f"""
execute as @a[tag={ns}.ww_active,scores={{{ns}.zb.in_game=1,{ns}.zb.downed=0}}] at @s run function {ns}:v{version}/zombies/whos_who/owner_tick
""")

	# The revive flow is the shared core; only the outcomes differ.
	write_versioned_function("zombies/whos_who/owner_tick", f"""
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id

{revive_body_detect()}

{revive_body_progress(f"{ns}:v{version}/zombies/whos_who/revive_complete")}

# The doppelganger fights on with the pistol; perks stay lost.
execute if score @s {ns}.zb.bleed matches ..0 run function {ns}:v{version}/zombies/whos_who/bleed_out
""")

	## Run as an owner whose body is revived, at them: gives back the perks (minus Who's Who) and the inventory.
	write_versioned_function("zombies/whos_who/recover", f"""
{ww_restore}
{ww_clear}
tag @s remove {ns}.ww_active

# Players cannot be data-modified, so the inventory goes back through inventory/restore_inventory.
execute store result storage {ns}:temp _ww_id.id int 1 run scoreboard players get @s {ns}.zb.downed_id
function {ns}:v{version}/zombies/whos_who/load_snapshot with storage {ns}:temp _ww_id
function {ns}:v{version}/zombies/inventory/restore_inventory
function {ns}:v{version}/zombies/inventory/refresh_perk_items
""")

	write_versioned_function("zombies/whos_who/revive_complete", f"""
function {ns}:v{version}/zombies/whos_who/recover
execute if score @s {ns}.zb.perk.juggernog matches 1.. run attribute @s minecraft:max_health base set 40
effect give @s minecraft:instant_health 1 10 true

scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
function {ns}:v{version}/zombies/revive/hide_body
scoreboard players set @s {ns}.zb.bleed 0
scoreboard players set @s {ns}.zb.revive_p 0

{TitleTimes.EVENT.cmd()}
title @s title ["❤"]
title @s subtitle [{{"text":"Body revived: you are whole again!","color":"green"}}]

# Paid like any revive, but not to an owner bringing their own body back.
tag @s remove {ns}.zb_reviver
{Xp.announce("zb", "revive", f'{MGS_TAG},{Text.player(ns, "@s", side="zb", color="green")},{{"text":"\'s body was revived: they are whole again!","color":"gray"}}', earner=f"@a[tag={ns}.zb_reviver]")}
{ZombiesFeedback.zb_sound('success')}
""")

	# Run as the owner: keep the pistol, perks stay lost.
	write_versioned_function("zombies/whos_who/bleed_out", f"""
function {ns}:v{version}/zombies/whos_who/forfeit
{TitleTimes.BAD_NEWS.cmd()}
title @s title ["☠"]
title @s subtitle [{{"text":"Your body bled out. Fight on with your pistol.","color":"gray"}}]
tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{Text.player(ns, "@s", side="zb", color="dark_aqua")},{{"text":"'s body bled out.","color":"gray"}}]
""")

	# Silently drop the body and snapshot. Runs on bleed out, and when a rebought Who's Who leaves a new body.
	write_versioned_function("zombies/whos_who/forfeit", f"""
scoreboard players operation #my_downed_id {ns}.data = @s {ns}.zb.downed_id
function {ns}:v{version}/zombies/revive/hide_body
execute store result storage {ns}:temp _ww_id.id int 1 run scoreboard players get @s {ns}.zb.downed_id
function {ns}:v{version}/zombies/whos_who/discard_snapshot with storage {ns}:temp _ww_id
{ww_clear}
tag @s remove {ns}.ww_active
scoreboard players set @s {ns}.zb.bleed 0
scoreboard players set @s {ns}.zb.revive_p 0
""")

	write_versioned_function("zombies/game_tick", f"""
execute if data storage {ns}:zombies game{{state:"active"}} run function {ns}:v{version}/zombies/whos_who/tick
""")

	# Bodies carry the downed_mannequin tags, so the revive start and stop hooks already kill them.
	write_versioned_function("zombies/start", f"""
tag @a remove {ns}.ww_active
data modify storage {ns}:zombies ww_inv set value {{}}
""")
	write_versioned_function("zombies/reset_player", f"tag @s remove {ns}.ww_active")
	write_versioned_function("zombies/stop", f"""
data modify storage {ns}:zombies ww_inv set value {{}}
""")

