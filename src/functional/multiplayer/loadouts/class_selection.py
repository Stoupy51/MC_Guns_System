""" Class selection menu and the perk effects applied when a loadout is equipped. """

# Imports
import json

from stewbeet import (
	Advancement,
	Dialog,
	DialogTag,
	Mem,
	Predicate,
	set_json_encoder,
	write_load_file,
	write_versioned_function,
)

from ....config.catalogs import TRIG_EDITOR_START, TRIG_MARKETPLACE, TRIG_MY_LOADOUTS
from ....config.stats.items import ItemBuilder
from ....config.stats.keys import BASE_WEAPON
from ...helpers import MGS_TAG
from ...helpers.dialogs import Dialogs
from ...helpers.pictures import PICTURES, picture_cell
from ...helpers.table import at_left, blank, text_width
from ..classes import MultiplayerClasses


# Functions
def generate_class_selection() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_load_file(f"""
# 1-10 standard class, negative custom loadout id, 0 none.
scoreboard objectives add {ns}.mp.class dummy

scoreboard objectives add {ns}.mp.death_count deathCount
# bs.id of whoever killed the player, from multiplayer/note_killer.
scoreboard objectives add {ns}.mp.killed_by dummy

scoreboard objectives add {ns}.class_menu minecraft.used:minecraft.warped_fungus_on_a_stick
""")

	write_versioned_function("player/tick", f"""
execute if score @s {ns}.class_menu matches 1.. if items entity @s weapon.mainhand *[custom_data~{{{ns}:{{class_menu:true}}}}] run function {ns}:v{version}/multiplayer/select_class
execute if score @s {ns}.class_menu matches 1.. if items entity @s weapon.mainhand *[custom_data~{{{ns}:{{main_menu:true}}}}] run function {ns}:v{version}/player/config/menu
scoreboard players set @s {ns}.class_menu 0
""")

	write_versioned_function("multiplayer/show_dialog", f"""
scoreboard players set #dialog_shown {ns}.data 1
$dialog show @s $(dialog)
""")

	## Built per player, so it is a dynamic dialog. #class_trigger is the trigger of their class, matching no button for a loadout.
	## Whoever plays without having picked one has the first class (see apply_class).
	write_versioned_function("multiplayer/select_class", f"""
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:{{text:"Select Your Class",color:"gold",bold:true}},body:{{type:"minecraft:plain_message",width:300,contents:{{text:"Pick a class, or build your own",color:"gray"}}}},actions:[],columns:2,pause:false,after_action:"none",exit_action:{json.dumps(Dialogs.close_action({"text": "Cancel"}))}}}

scoreboard players operation #class_trigger {ns}.data = @s {ns}.mp.class
execute if score #class_trigger {ns}.data matches 0 if entity @s[tag={ns}.give_class_menu] run scoreboard players set #class_trigger {ns}.data 1
execute if score #class_trigger {ns}.data matches ..-1 run function {ns}:v{version}/multiplayer/find_current_loadout
execute if score #class_trigger {ns}.data matches 1.. run scoreboard players add #class_trigger {ns}.data {MultiplayerClasses.TRIGGER_OFFSET}
data modify storage {ns}:temp class_iter set from storage {ns}:multiplayer classes_list
function {ns}:v{version}/multiplayer/build_class_btn with storage {ns}:temp class_iter[0]

data modify storage {ns}:temp dialog.actions append value {Dialogs.trigger_btn('["","📦 ",{text:"My Loadouts",color:"yellow",bold:true}]', '{text:"The classes you built"}', TRIG_MY_LOADOUTS)}
data modify storage {ns}:temp dialog.actions append value {Dialogs.trigger_btn('["","🌍 ",{text:"Marketplace",color:"light_purple",bold:true}]', '{text:"Public classes of every player"}', TRIG_MARKETPLACE)}
data modify storage {ns}:temp dialog.actions append value {Dialogs.trigger_btn('{text:"+ Create a loadout",color:"green",bold:true}', '{text:"Build a class from scratch"}', TRIG_EDITOR_START)}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

	## Appends one button per class, marking the player's own in the blank its label ends on, then recurses.
	mark: str = "  ✅"
	name_width: int = max(text_width(f" {preset['name']}") for preset in MultiplayerClasses.CLASSES.values())
	tooltip: str = (
		'["",{text:"$(name)",color:"gold",bold:true},"\\n",{text:"$(lore)",color:"gray"},"\\n\\n",'
		f'{picture_cell("$(main_gun)")},{{text:"  $(main_name)"}},{{text:"  x$(main_mag_count)",color:"gray"}},"\\n\\n",'
		f'{picture_cell("$(secondary_gun)")},{{text:"  $(secondary_name)"}},{{text:"  x$(secondary_mag_count)",color:"gray"}},"\\n\\n",'
		'"💣 ",{text:"$(equip_display)",color:"aqua"}$(perks_display)]'
	)
	label: str = f'["",{picture_cell("$(main_gun)")},{at_left('" $(name)"', name_width)},{blank(text_width(mark))}]'
	write_versioned_function("multiplayer/build_class_btn", f"""
$data modify storage {ns}:temp dialog.actions append value {Dialogs.trigger_btn(label, tooltip, "$(trigger_value)")}
$execute if score #class_trigger {ns}.data matches $(trigger_value) run data modify storage {ns}:temp dialog.actions[-1].label[-1] set value "{mark}"
$execute if score #class_trigger {ns}.data matches $(trigger_value) run data modify storage {ns}:temp dialog.body.contents set value {current_class_text("$(main_gun)", "$(name)")}

data remove storage {ns}:temp class_iter[0]
execute if data storage {ns}:temp class_iter[0] run function {ns}:v{version}/multiplayer/build_class_btn with storage {ns}:temp class_iter[0]
""")

	write_versioned_function("multiplayer/find_current_loadout", f"""
execute store result storage {ns}:temp _target.id int 1 run scoreboard players operation #class_trigger {ns}.data *= #minus_one {ns}.data
scoreboard players set #class_trigger {ns}.data 0
function {ns}:v{version}/multiplayer/custom/find with storage {ns}:temp _target
execute if data storage {ns}:temp _loadout run function {ns}:v{version}/multiplayer/show_current_loadout with storage {ns}:temp _loadout
""")
	write_versioned_function("multiplayer/show_current_loadout", f"""
$data modify storage {ns}:temp dialog.body.contents set value {current_class_text("$(main_gun)", "$(name)")}
""")

	## Quick Action launcher (#minecraft:quick_actions), opened from the pause screen: the only dialog kept as a file, since dialog tags only reference registered dialogs.
	## It fires trigger 1, the Player Settings menu of `/trigger mgs.player.config`; external_title is the pack name, which Minecraft shows when several packs add a quick action.
	pack_name: str = Mem.ctx.project_name
	Mem.ctx.data[ns].dialogs["open_menu"] = set_json_encoder(Dialog({
		"type": "minecraft:multi_action",
		"external_title": pack_name,
		"title": {"text": pack_name, "color": "gold", "bold": True},
		"body": [{"type": "minecraft:plain_message", "contents": {"text": "Settings, class, stats and players", "color": "gray"}}],
		"actions": [
			{
				"label": {"text": "Open Menu", "color": "green"},
				"action": {"type": "run_command", "command": f"/trigger {ns}.player.config set 1"},
			},
			{
				"label": {"text": "Join the Discord", "color": "blue"},
				"action": {"type": "open_url", "url": "https://discord.gg/anxzu6rA9F"},
			},
		],
		"columns": 1,
		"pause": False,
		"after_action": "none",
		"exit_action": Dialogs.close_action({"translate": "gui.cancel"}),
	}))

	# Merged, so other packs' entries stay.
	dialog_ref: str = f"{ns}:open_menu"
	qa_values: list[str] = []
	if "quick_actions" in Mem.ctx.data["minecraft"].dialogs_tags:
		qa_values = list(Mem.ctx.data["minecraft"].dialogs_tags["quick_actions"].data.get("values", []))
	if dialog_ref not in qa_values:
		qa_values.append(dialog_ref)
	Mem.ctx.data["minecraft"].dialogs_tags["quick_actions"] = set_json_encoder(
		DialogTag({"replace": False, "values": qa_values})
	)

	## Run as the player picking a class: 1 to 10 for a standard one, minus its id for a loadout.
	chosen: str = f'"",{MGS_TAG},["",{{"text":"Class set to"}}," "],{{"text":"$(name)","color":"green","bold":true}}'
	on_respawn: str = '{"text":" - will apply on respawn","color":"yellow"}'
	apply_now: str = f"""{{"text":" [✔]","color":"gold","hover_event":{{"action":"show_text","value":{{"text":"Click here to apply immediately (OP only)","color":"yellow"}}}},"click_event":{{"action":"run_command","command":"/function {ns}:v{version}/multiplayer/apply_class"}}}}"""
	write_versioned_function("multiplayer/choose_class", f"""
scoreboard players set #class_live {ns}.data 0
execute if score @s {ns}.mp.in_game matches 1 if data storage {ns}:multiplayer game{{state:"active"}} run scoreboard players set #class_live {ns}.data 1
execute if score @s {ns}.mi.in_game matches 1 if data storage {ns}:missions game{{state:"active"}} run scoreboard players set #class_live {ns}.data 1

# The first pick of someone who had none does not wait for a respawn (see apply_class).
execute if score #class_live {ns}.data matches 1 unless score @s {ns}.mp.class matches ..-1 unless score @s {ns}.mp.class matches 1.. run scoreboard players set #class_live {ns}.data 2
$scoreboard players set @s {ns}.mp.class $(class)
execute if score #class_live {ns}.data matches 2 run function {ns}:v{version}/multiplayer/apply_class

$execute unless score #class_live {ns}.data matches 1 unless entity @s[tag={ns}.config_access] run tellraw @s [{chosen}]
$execute unless score #class_live {ns}.data matches 1 if entity @s[tag={ns}.config_access] run tellraw @s [{chosen},{apply_now}]
$execute if score #class_live {ns}.data matches 1 unless entity @s[tag={ns}.config_access] run tellraw @s [{chosen},{on_respawn}]
$execute if score #class_live {ns}.data matches 1 if entity @s[tag={ns}.config_access] run tellraw @s [{chosen},{on_respawn},{apply_now}]
""")

	## Run as a player entering or coming back into a game. classes_list is ordered, so class N is at index N - 1.
	class_copies: str = "\n".join(
		f"execute if score @s {ns}.mp.class matches {class_num} run data modify storage {ns}:temp current_class set from storage {ns}:multiplayer classes_list[{class_num - 1}]"
		for class_num in MultiplayerClasses.CLASS_IDS.values()
	)
	write_versioned_function("multiplayer/apply_class", f"""
# No class picked: the default loadout, else the first class. The score stays at 0 then, so the first pick replaces it at once.
scoreboard players add @s {ns}.mp.class 0
execute if score @s {ns}.mp.class matches 0 if score @s {ns}.mp.default matches 1.. run scoreboard players operation @s {ns}.mp.class -= @s {ns}.mp.default
execute if score @s {ns}.mp.class matches 0 run data modify storage {ns}:temp current_class set from storage {ns}:multiplayer classes_list[0]

execute if score @s {ns}.mp.class matches ..-1 run return run function {ns}:v{version}/multiplayer/apply_custom_class
{class_copies}
function {ns}:v{version}/multiplayer/apply_class_dynamic
""")

	write_versioned_function("multiplayer/apply_custom_class", f"""
scoreboard players operation #loadout_id {ns}.data = @s {ns}.mp.class
scoreboard players operation #loadout_id {ns}.data *= #minus_one {ns}.data
execute store result storage {ns}:temp _target.id int 1 run scoreboard players get #loadout_id {ns}.data
function {ns}:v{version}/multiplayer/custom/find with storage {ns}:temp _target
execute unless data storage {ns}:temp _loadout run return run function {ns}:v{version}/multiplayer/replace_lost_class

# Same layout as a standard class. A loadout saved before knife camos has none, and apply_class_dynamic defaults it.
data modify storage {ns}:temp current_class set value {{slots:[],perks:[]}}
data modify storage {ns}:temp current_class.slots set from storage {ns}:temp _loadout.slots
data modify storage {ns}:temp current_class.perks set from storage {ns}:temp _loadout.perks
data modify storage {ns}:temp current_class.knife_camo set from storage {ns}:temp _loadout.knife_camo
function {ns}:v{version}/multiplayer/apply_class_dynamic
""")

	## Run as a player whose loadout was deleted by its author.
	first_class: str = next(iter(MultiplayerClasses.CLASSES.values()))["name"]
	write_versioned_function("multiplayer/replace_lost_class", f"""
execute if score @s {ns}.mp.default = #loadout_id {ns}.data run scoreboard players set @s {ns}.mp.default 0
scoreboard players set @s {ns}.mp.class 1
tellraw @s [{MGS_TAG},{{"text":"Your loadout no longer exists. Class set to {first_class}.","color":"yellow"}}]
function {ns}:v{version}/multiplayer/apply_class
""")

	## Scavenger and Quick Fix, run as the killer (signal listener).
	write_versioned_function("multiplayer/perks/on_kill", f"""
execute unless score @s {ns}.mp.in_game matches 1 run return fail

# Scavenger refills the spare magazines on every kill, not the loaded weapon.
execute if score @s {ns}.special.scavenger matches 1 run function {ns}:v{version}/multiplayer/perks/scavenger_refill

# Quick Fix starts health regen at once (last_hit threshold 100).
execute if score @s {ns}.special.quick_fix matches 1 run scoreboard players set @s {ns}.last_hit 100
execute if score @s {ns}.special.quick_fix matches 1 run effect give @s minecraft:regeneration 3 1 true
""", tags=[f"{ns}:signals/on_kill"])

	## Reuses the per-slot magazine refill; never the loaded weapon.
	scavenger_slot_checks: str = "".join(
		f'execute if items entity @s {slot} *[custom_data~{{{ns}:{{magazine:true}}}}] run function {ns}:v{version}/zombies/bonus/refill_magazine {{slot:"{slot}"}}\n'
		for slot in ItemBuilder.ALL_SLOTS
	)
	write_versioned_function("multiplayer/perks/scavenger_refill", f"""
{scavenger_slot_checks}
function {ns}:v{version}/ammo/compute_reserve
""")

	## Granted to the victim inside the death itself: by the next tick vanilla may have respawned them as a new entity with no attacker.
	Mem.ctx.data[ns].advancements[f"v{version}/multiplayer/killed_by_entity"] = set_json_encoder(Advancement({
		"criteria": {"requirement": {"trigger": "minecraft:entity_killed_player"}},
		"rewards": {"function": f"{ns}:v{version}/multiplayer/note_killer"},
	}), max_level=-1)
	write_versioned_function("multiplayer/note_killer", f"""
advancement revoke @s only {ns}:v{version}/multiplayer/killed_by_entity
execute unless score @s {ns}.mp.in_game matches 1 unless score @s {ns}.mi.in_game matches 1 run return 0
# A mission enemy has no bs.id until it kills someone.
execute on attacker unless score @s bs.id matches 0.. run function #bs.id:give_suid
execute store result score @s {ns}.mp.killed_by on attacker run scoreboard players get @s bs.id
""")

	Mem.ctx.data[ns].predicates[f"v{version}/multiplayer/is_noted_killer"] = set_json_encoder(Predicate({
		"type": "minecraft:entity_scores",
		"entity": "this",
		"scores": {"bs.id": {"type": "minecraft:score", "target": {"type": "minecraft:fixed", "name": "#temp"}, "score": f"{ns}.mp.killed_by"}},
	}), max_level=-1)

	## Run from player tick on a real vanilla death (environmental only).
	write_versioned_function("multiplayer/on_respawn", f"""
scoreboard players set @s {ns}.mp.death_count 0

# Already spectating: this vanilla death was handled as a simulated death in the same tick.
execute if score @s {ns}.mp.spectate_timer matches 1.. run return run scoreboard players reset @s {ns}.mp.killed_by
execute if entity @s[gamemode=spectator] run return run scoreboard players reset @s {ns}.mp.killed_by

scoreboard players add @s {ns}.mp.deaths 1
scoreboard players add @s {ns}.st.mp.deaths 1

# Vanilla damage kills land here, melee included (knives are an attack_damage attribute, not a raycast),
# so the kill is credited through signals/on_kill like a bullet kill.
tag @s add {ns}.temp_victim
scoreboard players operation #temp {ns}.mp.killed_by = @s {ns}.mp.killed_by
tag @a[predicate={ns}:v{version}/multiplayer/is_noted_killer] add {ns}.temp_killer
scoreboard players reset @s {ns}.mp.killed_by

# Self-damage: no kill credit, and the fall-through prints a self-death message.
execute if entity @s[tag={ns}.temp_killer] run tag @s remove {ns}.temp_killer

execute if entity @a[tag={ns}.temp_killer] run function {ns}:v{version}/multiplayer/vanilla_kill_credit
execute unless entity @a[tag={ns}.temp_killer] run function {ns}:v{version}/multiplayer/random_death_message
tag @s remove {ns}.temp_victim

# Vanilla moved the player to their respawn point, the lobby: they spectate from where they died, as after a simulated death.
function {ns}:v{version}/multiplayer/return_to_death_spot

function {ns}:v{version}/multiplayer/enter_death_spectate
""")

	write_versioned_function("multiplayer/return_to_death_spot", f"""
data modify storage {ns}:temp _death set value {{}}
data modify storage {ns}:temp _death.dimension set from entity @s LastDeathLocation.dimension
execute store result storage {ns}:temp _death.x int 1 run data get entity @s LastDeathLocation.pos[0]
execute store result storage {ns}:temp _death.y int 1 run data get entity @s LastDeathLocation.pos[1]
execute store result storage {ns}:temp _death.z int 1 run data get entity @s LastDeathLocation.pos[2]
execute if data storage {ns}:temp _death.dimension run function {ns}:v{version}/multiplayer/tp_to_death_spot with storage {ns}:temp _death
""")
	write_versioned_function("multiplayer/tp_to_death_spot", "$execute in $(dimension) run tp @s $(x) $(y) $(z)")

	## Run as the victim, with {ns}.temp_killer on the attacker. Same credit as simulate_death_fire_kill: the gamemode's on_kill and the on-kill perks.
	write_versioned_function("multiplayer/vanilla_kill_credit", f"""
# Melee, fall and fire never go through the raycast, so no headshot; cleared so a previous bullet kill cannot leak into it.
scoreboard players set #mp_kill_headshot {ns}.data 0
data modify storage {ns}:temp kill_icon set value ""
execute if items entity @a[tag={ns}.temp_killer] weapon.mainhand *[custom_data~{{{ns}:{{knife:true}}}}] run function {ns}:v{version}/shared/set_kill_icon {{{BASE_WEAPON}:"combat_knife"}}

# The game already added this kill to the playerKillCount objectives, unlike that of a bullet.
scoreboard players set #mp_kill_vanilla {ns}.data 1
execute as @a[tag={ns}.temp_killer] run function #{ns}:signals/on_kill
scoreboard players set #mp_kill_vanilla {ns}.data 0

function {ns}:v{version}/multiplayer/random_kill_message
""")

	write_versioned_function("multiplayer/spectate_random_player", f"spectate @r[scores={{{ns}.mp.in_game=1}},gamemode=!spectator] @s")

	write_versioned_function("multiplayer/actual_respawn", f"""
function {ns}:v{version}/multiplayer/respawn_tp

# The stamina system owns the hunger bar.
scoreboard players set @s {ns}.stam_seen 0

function {ns}:v{version}/multiplayer/apply_class

gamemode adventure @s

execute if data storage {ns}:multiplayer game.map.respawn_commands[0] at @s run function {ns}:v{version}/shared/run_respawn_commands {{mode:"multiplayer"}}

# Run as the respawning player.
function {ns}:v{version}/shared/maps/call_script_at_base {{mode:"multiplayer",script:"respawn"}}
""")

	write_versioned_function("player/tick", f"""
# death_count comes from the deathCount criterion.
execute if data storage {ns}:multiplayer game{{state:"active"}} if score @s {ns}.mp.in_game matches 1 if score @s {ns}.mp.death_count matches 1.. run function {ns}:v{version}/multiplayer/on_respawn

execute if data storage {ns}:missions game{{state:"active"}} if score @s {ns}.mi.in_game matches 1 if score @s {ns}.mp.death_count matches 1.. run function {ns}:v{version}/missions/on_respawn
""")


def current_class_text(gun: str, name: str) -> str:
	""" SNBT of the line above the classes naming the player's own. """
	return f'[{{text:"Your class:  ",color:"gray"}},["",{PICTURES.component(gun)},{{text:"  {name}",color:"gold"}}]]'

