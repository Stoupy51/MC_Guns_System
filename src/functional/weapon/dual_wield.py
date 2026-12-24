""" Dual wield: a gun whose stats hold `dual_wield` is fired along with a second one in the off hand, its twin.

The right click fires the gun and the left click its twin. Held down, the right button fires both when they are automatic.
The twin may be any gun, with its own magazine and pace. Its scores are a second set, put in place of the first one for the time of a shot or a reload:
the code of the weapons then works on it without knowing that there are two.
"""
# Imports
from stewbeet import ItemModifier, Mem, set_json_encoder, write_function, write_load_file, write_versioned_function

from ...config.stats.keys import BASE_WEAPON, CAPACITY, DUAL_WIELD, FIRE_MODE, MODELS, REMAINING_BULLETS, WEAPON_ID
from ..helpers import MGS_TAG
from ..helpers.probes import Probe

# Constants
LEFT_SCORES: dict[str, str] = {
	REMAINING_BULLETS: "left_bullets",
	"reserve_ammo": "left_reserve",
	"cooldown": "left_cooldown",
	"pending_clicks": "left_pending",
	"held_click": "left_held",
	"burst_count": "left_burst",
}
""" Each score of a gun, and the one its twin has for it. """


# Functions
def main() -> None:
	write_hands()
	write_triggers()
	write_magazines()
	write_twin()
	write_pairing()


def write_hands() -> None:
	""" Write the functions putting the twin in place of the gun, and back. `#shot_hand` is 2 in between, and tells a shot apart: 1 for a gun with a twin, else 0. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	twin: str = f"storage {ns}:gun right.stats.{DUAL_WIELD}"

	write_load_file("\n".join(f"scoreboard objectives add {ns}.{left} dummy" for left in LEFT_SCORES.values()))
	swap: str = "\n".join(f"scoreboard players operation @s {ns}.{right} >< @s {ns}.{left}" for right, left in LEFT_SCORES.items())

	write_versioned_function("dual_wield/take_left", f"""
{swap}
scoreboard players set #shot_hand {ns}.data 2
scoreboard players set #reserve_due {ns}.data 0

data modify storage {ns}:gun right set from storage {ns}:gun all
execute if data {twin}.stats run data modify storage {ns}:gun all.stats set from {twin}.stats
execute if data {twin}.sounds run data modify storage {ns}:gun all.sounds set from {twin}.sounds
""")
	write_versioned_function("dual_wield/take_right", f"""
{swap}
scoreboard players set #shot_hand {ns}.data 0
data modify storage {ns}:gun all set from storage {ns}:gun right
execute if score #reserve_due {ns}.data matches 1 run function {ns}:v{version}/ammo/compute_reserve
""")


def write_triggers() -> None:
	""" Write the clicks. The twin is a fungus on a stick to read the right one, as holding a consumable makes the client ignore left clicks. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	stats: str = f"storage {ns}:gun all.stats"

	write_versioned_function("dual_wield/right_click", f"""
scoreboard players set @s {ns}.held_click 0
scoreboard players set @s {ns}.pending_clicks 1
execute if data {stats}{{{FIRE_MODE}:"semi"}} run return 0
execute if data {stats}{{{FIRE_MODE}:"pump"}} run return 0

# The client repeats a held click every 4 ticks: these keep firing until the next one.
scoreboard players set @s {ns}.pending_clicks 5

# Two automatic guns fire together.
execute unless data {stats}{{{FIRE_MODE}:"auto"}} run return 0
execute if data {stats}.{DUAL_WIELD}.stats unless data {stats}.{DUAL_WIELD}.stats{{{FIRE_MODE}:"auto"}} run return 0
scoreboard players set @s {ns}.held_click 1
scoreboard players set @s {ns}.left_held 1
scoreboard players set @s {ns}.left_pending 5
""")

	write_versioned_function("dual_wield/left_click", f"""
execute if entity @s[tag={ns}.reloading] run return 0

# A burst goes on by itself.
execute if score @s {ns}.left_burst matches 1.. if score @s {ns}.left_pending matches 0.. run return 0
scoreboard players set @s {ns}.left_burst 0
scoreboard players set @s {ns}.left_held 0
scoreboard players set @s {ns}.left_pending 1
""")

	# Run from player/tick while a click is pending for the twin.
	write_versioned_function("dual_wield/left_trigger", f"""
execute if entity @s[tag={ns}.reloading] run return run scoreboard players remove @s {ns}.left_pending 1

scoreboard players set #left_reload {ns}.data 0
scoreboard players set @s {ns}.ab_force 1
function {ns}:v{version}/dual_wield/take_left
function {ns}:v{version}/player/trigger
function {ns}:v{version}/dual_wield/take_right
execute if score #left_reload {ns}.data matches 1 run function {ns}:v{version}/ammo/reload
""")

	write_versioned_function("player/fire_weapon", f"""
execute unless score #shot_hand {ns}.data matches 2 store success score #shot_hand {ns}.data if data {stats}.{DUAL_WIELD}
execute if score #shot_hand {ns}.data matches 1 run function {ns}:v{version}/dual_wield/right_shot
execute if score #shot_hand {ns}.data matches 2 run {kick("offhand", 2)}
""", prepend=True)
	write_versioned_function("dual_wield/right_shot", f"""
{kick("mainhand", 2)}

# Two automatic guns shoot in turn: the twin waits for half the cooldown.
execute unless data {stats}{{{FIRE_MODE}:"auto"}} run return 0
scoreboard players operation #half_way {ns}.data = @s {ns}.cooldown
scoreboard players operation #half_way {ns}.data += #total_tick {ns}.data
scoreboard players operation #half_way {ns}.data /= #2 {ns}.data
scoreboard players operation @s {ns}.left_cooldown > #half_way {ns}.data
""")

	write_versioned_function("player/offhand_swap_check", "\n".join(
		f"execute if items entity @s weapon.{hand} *[repair_cost={ticks}] run {kick(hand, ticks - 1)}"
		for hand in ("mainhand", "offhand") for ticks in (1, 2)
	))


def write_magazines() -> None:
	""" Write the magazine of the twin: what a reload loads, what is left in the inventory, and what the item remembers once it is put away. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	stats: str = f"storage {ns}:gun all.stats"
	twin: str = f"{stats}.{DUAL_WIELD}"

	# Zombies keeps one magazine by gun, which feeds both.
	write_versioned_function("dual_wield/take_left_magazine", f"""
function {ns}:v{version}/dual_wield/take_left
execute if score @s {ns}.zb.in_game matches 1 run data modify {stats}.{BASE_WEAPON} set from storage {ns}:gun right.stats.{BASE_WEAPON}
""")

	# Both guns reload at once. Asked by the twin, it waits for its shot to be over.
	write_versioned_function("ammo/reload", f"""
execute if score #shot_hand {ns}.data matches 2 run return run scoreboard players set #left_reload {ns}.data 1
""", prepend=True)
	write_versioned_function("ammo/check_reload", f"""
execute if data {twin} run function {ns}:v{version}/dual_wield/check_reload
""")
	write_versioned_function("dual_wield/check_reload", f"""
scoreboard players operation #right_can_reload {ns}.data = #can_reload {ns}.data
function {ns}:v{version}/dual_wield/take_left_magazine
execute store result score #can_reload {ns}.data run function {ns}:v{version}/ammo/check_magazine
function {ns}:v{version}/dual_wield/take_right
scoreboard players operation #can_reload {ns}.data > #right_can_reload {ns}.data
""")
	write_versioned_function("dual_wield/fill_magazine", f"""
function {ns}:v{version}/dual_wield/take_left_magazine
function {ns}:v{version}/ammo/fill_magazine
function {ns}:v{version}/dual_wield/take_right
""")

	# Counted for both guns at once: a kill or a reload of the twin asks for it once the first gun is back.
	write_versioned_function("ammo/compute_reserve", f"""
execute if score #shot_hand {ns}.data matches 2 run return run scoreboard players set #reserve_due {ns}.data 1
""", prepend=True)
	write_versioned_function("ammo/compute_reserve", f"""
execute if data {twin} run function {ns}:v{version}/dual_wield/compute_reserve
""")
	write_versioned_function("dual_wield/compute_reserve", f"""
# -1 when the twin loads the magazines of the first gun, already counted.
function {ns}:v{version}/dual_wield/take_left_magazine
scoreboard players set @s {ns}.reserve_ammo -1
data modify storage {ns}:temp twin_weapon set from storage {ns}:gun right.stats.{BASE_WEAPON}
execute store success score #own_magazines {ns}.data run data modify storage {ns}:temp twin_weapon set from {stats}.{BASE_WEAPON}
execute if score #own_magazines {ns}.data matches 1 run scoreboard players set @s {ns}.reserve_ammo 0
execute if score #own_magazines {ns}.data matches 1 run function {ns}:v{version}/ammo/reserve/scan with {stats}
function {ns}:v{version}/dual_wield/take_right
""")

	Mem.ctx.data[ns].item_modifiers[f"v{version}/update_left_ammo"] = set_json_encoder(ItemModifier({
		"type": "minecraft:copy_custom_data", "source": {"type": "minecraft:storage", "source": f"{ns}:temp"},
		"ops": [{"source": "left_bullets", "target": f"{ns}.stats.{DUAL_WIELD}.{REMAINING_BULLETS}", "op": "replace"}],
	}), max_level=-1)
	pair: str = f"*[custom_data~{{{ns}:{{stats:{{{DUAL_WIELD}:{{}}}}}}}}]"
	held: str = f"*[custom_data~{{{ns}:{{stats:{{{REMAINING_BULLETS}:-1}}}}}}]"

	# Out of the inventory, then back.
	away: str = f"storage {ns}:data put_away[{{id:$({WEAPON_ID})}}].left"
	write_versioned_function("ammo/put_away", f"""
$execute store result {away} int 1 run scoreboard players get @s {ns}.left_bullets
""")
	write_versioned_function("ammo/take_back", f"""
$execute store result score @s {ns}.left_bullets run data get {away}
""", prepend=True)

	# Equipped, unless both counts are still in the scores.
	write_versioned_function("ammo/copy_data", f"""
execute unless data {stats}{{{REMAINING_BULLETS}:-1}} run function {ns}:v{version}/dual_wield/load_magazine
""", prepend=True)
	write_versioned_function("dual_wield/load_magazine", f"""
# None without a twin, and a full one for a twin that never shot.
scoreboard players set @s {ns}.left_bullets 0
execute unless data {twin} run return 0
execute store result score @s {ns}.left_bullets run data get {stats}.{CAPACITY}
execute if data {twin}.stats store result score @s {ns}.left_bullets run data get {twin}.stats.{CAPACITY}
execute if data {twin}.{REMAINING_BULLETS} store result score @s {ns}.left_bullets run data get {twin}.{REMAINING_BULLETS}
""")

	# Put away.
	write_versioned_function("ammo/set_count", f"""
execute store result storage {ns}:temp left_bullets int 1 run scoreboard players get @s {ns}.left_bullets
$execute if items entity @s $(slot) {pair} run item modify entity @s $(slot) {ns}:v{version}/update_left_ammo
""", prepend=True)

	# Run by zombies/bonus/reload_weapon_slot, which left the components of the gun in storage.
	components: str = f'storage {ns}:temp components."minecraft:custom_data".{ns}.stats'
	write_versioned_function("dual_wield/refill", f"""
data modify storage {ns}:temp left_bullets set from {components}.{CAPACITY}
data modify storage {ns}:temp left_bullets set from {components}.{DUAL_WIELD}.stats.{CAPACITY}
$item modify entity @s $(slot) {ns}:v{version}/update_left_ammo
$execute if items entity @s $(slot) {held} store result score @s {ns}.left_bullets run data get storage {ns}:temp left_bullets
""")


def write_twin() -> None:
	""" Write the gun of the off hand, there as long as the other one is held and gone with it for a reload. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	twin: str = f"*[custom_data~{{{ns}:{{twin:true}}}}]"

	write_versioned_function("switch/on_weapon_switch", f"""
# The next gun may be a dual wield too, with another twin.
execute if items entity @s weapon.offhand {twin} run item replace entity @s weapon.offhand with minecraft:air
scoreboard players operation @s {ns}.left_cooldown = @s {ns}.cooldown
scoreboard players set @s {ns}.left_pending -1
scoreboard players set @s {ns}.left_burst 0
""")

	write_versioned_function("player/tick", f"""
execute if data storage {ns}:gun all.stats.{DUAL_WIELD} unless entity @s[tag={ns}.reloading] unless items entity @s weapon.offhand * run function {ns}:v{version}/dual_wield/draw
execute if items entity @s weapon.offhand {twin} run function {ns}:v{version}/dual_wield/check
""")
	write_versioned_function("dual_wield/check", f"""
execute if data storage {ns}:gun all.stats.{DUAL_WIELD} unless entity @s[tag={ns}.reloading] run return 0
item replace entity @s weapon.offhand with minecraft:air
""")

	write_versioned_function("dual_wield/draw", f"""
# One moved elsewhere from the inventory screen goes away first.
clear @s {twin}

# The main gun lets the right click through to the twin, and stays still on a left click.
item modify entity @s weapon.mainhand {{type:"minecraft:set_components",components:{{"!minecraft:consumable":{{}},"!minecraft:food":{{}},"minecraft:attack_animation":{{type:"none"}}}}}}

data modify storage {ns}:temp twin.name set from storage {ns}:gun all.stats.{DUAL_WIELD}.name
data modify storage {ns}:temp twin.model set from storage {ns}:gun all.stats.{MODELS}.normal
data modify storage {ns}:temp twin.model set from storage {ns}:gun all.stats.{DUAL_WIELD}.model
function {ns}:v{version}/dual_wield/give_twin with storage {ns}:temp twin
""")
	write_versioned_function("dual_wield/give_twin", f"""
$item replace entity @s weapon.offhand with minecraft:warped_fungus_on_a_stick[item_model="$(model)",item_name=$(name),max_stack_size=1,custom_data={{{ns}:{{twin:true}}}}]
""")


def write_pairing() -> None:
	""" Write the functions making a dual wield of any two guns: `pair` for a map to add its own, `give` to try one. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	gun: str = f"*[custom_data~{{{ns}:{{gun:true}}}}]"
	item: str = f'entity {Probe.ITEM_DISPLAY} item.components."minecraft:custom_data".{ns}'
	twin: str = f"storage {ns}:temp twin_gun"

	write_versioned_function("dual_wield/read_twin", f"""
data modify {twin} set value {{}}
data modify {twin}.name set from entity {Probe.ITEM_DISPLAY} item.components."minecraft:item_name"
data modify {twin}.model set from {item}.stats.{MODELS}.normal
data modify {twin}.stats set from {item}.stats
data modify {twin}.sounds set from {item}.sounds
data modify {twin}.{REMAINING_BULLETS} set from {twin}.stats.{REMAINING_BULLETS}
data remove {twin}.stats.{DUAL_WIELD}
""")

	# Run as a player holding the first gun.
	write_versioned_function("dual_wield/add_twin", f"""
function {ns}:v{version}/utils/copy_gun_data
data modify storage {ns}:gun all.stats.{DUAL_WIELD} set from {twin}
item modify entity @s weapon.mainhand {ns}:v{version}/update_stats

# A gun already in hand has its bullets in the scores.
execute if data storage {ns}:gun all.stats{{{REMAINING_BULLETS}:-1}} run function {ns}:v{version}/dual_wield/load_magazine
""")

	# Run as whoever holds the pair. The suffix goes after the name of the gun, before its Pack-a-Punch level.
	write_versioned_function("dual_wield/add_suffix", f"""
${Probe.item("$(slot)")}
data modify storage {ns}:temp pair_name set value {{}}
$data modify storage {ns}:temp pair_name.slot set value "$(slot)"
data modify storage {ns}:temp pair_name.name set from entity {Probe.ITEM_DISPLAY} item.components."minecraft:item_name"
execute unless data {item}.stats.pap_level run data modify storage {ns}:temp pair_name.name.extra append from {item}.stats.{DUAL_WIELD}.suffix
execute if data {item}.stats.pap_level run data modify storage {ns}:temp pair_name.name.extra insert -2 from {item}.stats.{DUAL_WIELD}.suffix
function {ns}:v{version}/dual_wield/set_name with storage {ns}:temp pair_name
""")
	write_versioned_function("dual_wield/set_name", """
$item modify entity @s $(slot) {type:"minecraft:set_components",components:{"minecraft:item_name":$(name)}}
""")

	write_function(f"{ns}:dual_wield/pair", f"""
# Run as a player holding a gun in each hand: the one of the off hand becomes the twin of the other.
execute unless items entity @s weapon.mainhand {gun} run return fail
execute unless items entity @s weapon.offhand {gun} run return fail

{Probe.item("weapon.offhand")}
function {ns}:v{version}/dual_wield/read_twin
function {ns}:v{version}/dual_wield/add_twin
item replace entity @s weapon.offhand with minecraft:air
""")

	not_a_gun: dict[str, str] = {
		side: f'$execute unless items entity {Probe.ITEM_DISPLAY} contents {gun} run return run tellraw @s [{MGS_TAG},{{"text":"Not a gun: ","color":"red"}},{{"text":"$({side})","color":"yellow"}}]'
		for side in ("left", "right")
	}
	write_function(f"{ns}:dual_wield/give", f"""
# Run as a player: /function {ns}:dual_wield/give {{right:"deagle",left:"m1911"}}
$loot replace entity {Probe.ITEM_DISPLAY} contents loot {ns}:i/$(left)
{not_a_gun["left"]}
function {ns}:v{version}/dual_wield/read_twin
$loot replace entity {Probe.ITEM_DISPLAY} contents loot {ns}:i/$(right)
{not_a_gun["right"]}
$execute if score @s {ns}.zb.in_game matches 1 run return run function {ns}:v{version}/dual_wield/give_zombies {{right:"$(right)"}}

data modify storage {ns}:temp _give set value {{}}
data modify storage {ns}:temp _give.Item set from entity {Probe.ITEM_DISPLAY} item
data modify storage {ns}:temp _give.Item.components."minecraft:custom_data".{ns}.stats.{DUAL_WIELD} set from {twin}
data modify storage {ns}:temp _give.Owner set from entity @s UUID
execute at @s run function {ns}:v{version}/shared/drops/give_item with storage {ns}:temp _give
""")
	write_versioned_function("dual_wield/give_zombies", f"""
# The game only keeps the guns of its slots, each with its magazine: this one takes the place of the gun in hand.
execute store result score #pair_slot {ns}.data store result storage {ns}:temp pair_slot.slot int 1 run data get entity @s SelectedItemSlot
execute unless score #pair_slot {ns}.data matches 1..3 run return run tellraw @s [{MGS_TAG},{{"text":"Hold the gun to replace first.","color":"red"}}]

$data modify storage {ns}:temp pair_slot.weapon_id set value "$(right)"
data modify storage {ns}:temp _dropmag_args set value {{}}
data modify storage {ns}:temp _dropmag_args.bw set from {item}.stats.{BASE_WEAPON}
function {ns}:v{version}/shared/drops/mag_lookup
data modify storage {ns}:temp pair_slot.magazine_id set from storage {ns}:temp _dropmag_args.mag
function {ns}:v{version}/zombies/wallbuys/give_to_slot with storage {ns}:temp pair_slot
function {ns}:v{version}/dual_wield/add_twin
""")


def kick(hand: str, ticks: int) -> str:
	""" Command marking the gun of @s in a hand as recoiling for some ticks: the game lowers a held item that changes, and raises it once it is back. """
	return f'item modify entity @s weapon.{hand} {{type:"minecraft:set_components",components:{{"minecraft:repair_cost":{ticks}}}}}'

