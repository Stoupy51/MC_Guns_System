""" The tuning constants behind the escort (caps, radii and timeouts), and the selector of a zombie's own trader. """
# Constants
MAX_ESCORTS: int = 16
""" Max simultaneous escorts; stuck zombies beyond this use the teleport rescue instead. """

ESCORT_TTL: int = 900
""" Escort lifetime in ticks before the teleport-rescue fallback. Hard cap only: a trader that is
itself stuck is caught much earlier by the watchdog.
Each escort adds its serial mod 20, so the once-a-second work of concurrent escorts falls on different ticks. """

ESCORT_HASTE: float = 0.04
""" Movement speed an escort has on top of its zombie's own, since a monkey bomb lives about 9 s and the whole horde should come to it. """

WATCHDOG_GIVE_UP: int = 5
""" Seconds without leaving the current block before the escort gives up early. """

PATHFINDING_RANGE: int = 96
""" Escort trader follow_range for a far target. The budget scales live with this attribute (Mob.java
onAttributeUpdated): max A* nodes = value*16, region radius = value+8. The default 16 cannot afford
stair detours, so a trader whose target is on another floor hugs the closest point below it. """

PATHFINDING_TIERS: dict[int, int] = {24: 48, 48: 72}
""" Target distance cap to the follow_range used under it, nearest first; beyond the last cap, PATHFINDING_RANGE.
48 (768 nodes) still affords the detour to a close target on another floor. """

RETARGET_MOVE: int = 4
""" wander_target is rewritten only once its target moved this many blocks along some axis, or after the goal cleared it. """

RELEASE_RADIUS: int = 10
""" Hand back to vanilla zombie AI once an alive player is within this radius AND visible. """

PAP_ROOM_TAG: str = "zb_in_pap_room"
LURE_RELEASE: int = 8
""" PaP-room lure: when every alive player carries the `<ns>.zb_in_pap_room` tag, escorts aim at the map's lure centre instead of a player.
That spreads the horde to the middle of the map.
Maps opt in through the #<ns>:zombies/setup_lure tag and put the tag on the players their teleporter sends into the room, then take it off on the way out.
A lured zombie is released within LURE_RELEASE of the centre marker.
"""

RELEASE_RADIUS_CLOSE: int = 6
""" Release unconditionally within this radius: vanilla AI handles it even around corners, and the
visibility check aims at the player's FEET, which slabs or stairs can fail forever. """

TRADER_REACH_GUARD: int = 6
""" Radius of the "a trader must never be right-clickable" safeguard.
Do not lower it: zombies raises minecraft:entity_interaction_range to 5 (preload_complete), so the vanilla 3 does not apply.
Monkey-bomb traders are exempt; the right_click_entity advancement (weapon/common) recovers their eaten click.
"""

WALK_ARRIVAL: int = 4
""" Walk-to spawns (map editor "walk_to"): hand back to vanilla AI once the zombie is within this
many blocks of the spot it was sent to. An intact barricade on the way ends the ride earlier still
(barricades/freeze_zombies calls end_at_trader), which is what lets a target placed just inside a
window read as "break in through it, then fight normally". """

MONKEY_RELEASE: int = 4
""" A monkey-escorted zombie stops riding and holds within this many blocks of the thrown monkey.
Zombies then spread along their approach paths instead of stacking, well inside the 7-block blast.
"""


# Functions
def escort_trader(ns: str, version: str, tag: str = "zb_escort") -> str:
	""" The selector of the trader whose id is in #zb_escort_id, which a function run as an escorted zombie sets first. """
	return f"@n[type=minecraft:wandering_trader,tag={ns}.{tag},distance=..8,predicate={ns}:v{version}/zombies/escort/id_match]"

