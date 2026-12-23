""" The passive and the ability a player picks for a Zonweeb game, in one menu shown while it gets ready. """
# Imports
import json
from dataclasses import dataclass

from stewbeet import Mem, write_versioned_function

from ...helpers import MGS_TAG
from ...helpers.dialogs import Dialogs


# Classes
@dataclass(frozen=True)
class Choice:
	""" A passive or an ability of the menu, whose button sends `trigger` (dispatched in player_config). """
	trigger: int
	objective: str
	""" `zb.passive` or `zb.ability`, set to `value`. """
	value: int
	icon: str
	name: str
	color: str
	effect: str


# Constants
CHOICES: tuple[Choice, ...] = (
	Choice(trigger=6, objective="zb.passive", value=1, icon="💰", name="x1.2 Points", color="gold", effect="your kills pay 20% more"),
	Choice(trigger=7, objective="zb.passive", value=2, icon="⏱", name="x1.5 Power-ups", color="aqua", effect="they last 50% longer for the whole team"),
	Choice(trigger=8, objective="zb.ability", value=1, icon="🏃", name="Coward", color="yellow", effect="under half health, you escape to a spawn, once a round"),
	Choice(trigger=9, objective="zb.ability", value=2, icon="🛡", name="Guardian", color="green", effect="an iron golem fights beside you every round"),
)


# Functions
def generate_zombies_abilities() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	effects: str = ",".join(
		f'{{type:"minecraft:plain_message",width:400,contents:["","{choice.icon}  ",{{text:"{choice.name}",color:"{choice.color}"}},{{text:"  {choice.effect}",color:"gray"}}]}}'
		for choice in CHOICES
	)
	buttons: str = ",".join(
		Dialogs.trigger_btn(f'["","{choice.icon} ",{{text:"{choice.name}",color:"{choice.color}"}}]', f'{{text:"{choice.effect.capitalize()}"}}', choice.trigger)
		for choice in CHOICES
	)
	picked: str = "\n".join(
		f'execute if score @s {ns}.{choice.objective} matches {choice.value} run data modify storage {ns}:temp dialog.actions[{index}].label append value "  ✅"'
		for index, choice in enumerate(CHOICES)
	)
	write_versioned_function("zombies/passive_ability_menu", f"""
execute unless data storage {ns}:zombies game{{variant:"zonweeb"}} run return fail
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:["","🧟 ",{{text:"One passive, one ability",color:"dark_green",bold:true}}," 🧟"],body:[{effects}],actions:[{buttons}],columns:2,pause:false,after_action:"none",exit_action:{json.dumps(Dialogs.close_action("Skip"))}}}
{picked}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

	## A pick is final once the game runs, or a new one would reset nothing but still swap mid-fight.
	picks: str = "\n".join(
		f"execute if score @s {ns}.player.config matches {choice.trigger} if score @s {ns}.{choice.objective} matches 1.. unless data storage {ns}:zombies game{{state:\"preparing\"}} "
		f"run return run function {ns}:v{version}/zombies/passive_ability_final\n"
		f"execute if score @s {ns}.player.config matches {choice.trigger} run scoreboard players set @s {ns}.{choice.objective} {choice.value}"
		for choice in CHOICES
	)
	write_versioned_function("zombies/passive_ability_pick", f"""
execute unless data storage {ns}:zombies game{{variant:"zonweeb"}} run return fail
execute unless score @s {ns}.zb.in_game matches 1 run return fail
{picks}

# The menu stays up until both are picked.
execute if score @s {ns}.zb.passive matches 1.. if score @s {ns}.zb.ability matches 1.. run return run function {ns}:v{version}/zombies/passive_ability_done
function {ns}:v{version}/zombies/passive_ability_menu
""")
	write_versioned_function("zombies/passive_ability_final", f"""
tellraw @s [{MGS_TAG},{{"text":"Your picks are final until the end of the game.","color":"red"}}]
""")

	names: str = "\n".join(
		f'execute if score @s {ns}.{choice.objective} matches {choice.value} run data modify storage {ns}:temp _zb_picks append value ["","{choice.icon} ",{{"text":"{choice.name}","color":"{choice.color}"}},"  "]'
		for choice in CHOICES
	)
	write_versioned_function("zombies/passive_ability_done", f"""
data modify storage {ns}:temp _zb_picks set value []
{names}
tellraw @s [{MGS_TAG},{{"text":"Your picks:  ","color":"gray"}},{{"storage":"{ns}:temp","nbt":"_zb_picks[]","interpret":true,"separator":""}}]
""")

	write_versioned_function("zombies/ability_tick", f"""
execute as @a[scores={{{ns}.zb.in_game=1,{ns}.zb.ability=1,{ns}.zb.ability_cd=0,{ns}.health=1..20}},gamemode=!spectator] at @s run function {ns}:v{version}/zombies/perks/coward
""")

	write_versioned_function("zombies/perks/coward", f"""
# Half of 20 HP, or of Juggernog's 40.
execute if score @s {ns}.health matches 11.. unless score @s {ns}.zb.perk.juggernog matches 1 run return 0

function {ns}:v{version}/zombies/respawn_tp
scoreboard players set @s {ns}.zb.ability_cd 1
effect give @s speed 5 1 true
effect give @s regeneration 5 1 true
data modify storage smithed.actionbar:input message set value {{json:["🏃 ",{{"text":"Coward! You escaped to a spawn","color":"yellow"}}],priority:"notification",freeze:50}}
function #smithed.actionbar:message
""")

	## Run at round start: a fresh one for each owner, so last round's leave.
	write_versioned_function("zombies/perks/guardians", f"""
kill @e[type=minecraft:iron_golem,tag={ns}.guardian_golem]
execute as @a[scores={{{ns}.zb.in_game=1,{ns}.zb.ability=2}},gamemode=!spectator] at @s run function {ns}:v{version}/zombies/perks/guardian
""")
	write_versioned_function("zombies/perks/guardian", f"""
# Player-made, or a stray bullet would turn it against its owner.
summon minecraft:iron_golem ~ ~ ~ {{Tags:["{ns}.guardian_golem","{ns}.zombies_entity"],PlayerCreated:1b,DeathLootTable:"minecraft:empty",CustomName:{{"text":"Guardian","color":"green"}}}}
data modify storage smithed.actionbar:input message set value {{json:["🛡 ",{{"text":"Your guardian is here","color":"green"}}],priority:"notification",freeze:50}}
function #smithed.actionbar:message
""")

	write_versioned_function("zombies/game_tick", f"""
execute if data storage {ns}:zombies game{{variant:"zonweeb"}} run function {ns}:v{version}/zombies/ability_tick
""")
	write_versioned_function("zombies/start_round", f"""
scoreboard players remove @a[scores={{{ns}.zb.in_game=1,{ns}.zb.ability_cd=1..}}] {ns}.zb.ability_cd 1
execute if data storage {ns}:zombies game{{variant:"zonweeb"}} run function {ns}:v{version}/zombies/perks/guardians
""")

