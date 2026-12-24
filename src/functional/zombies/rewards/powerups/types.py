""" The power-up registry: what each one looks like, how long it lasts and how it sounds. """
# Imports
from dataclasses import dataclass


# Classes
@dataclass(frozen=True)
class PowerupType:
	""" One power-up drop: its appearance, its dispatch number, and how it activates. """
	display: str
	color: str
	type_num: int
	""" Integer used in scoreboards and in the spawn dispatch. """
	tier: str
	""" "common" or "rare"; a rare one has a 25% chance to join each shuffle cycle. """

	duration: int = 0
	""" Active duration in ticks, 0 for an effect that happens at once. """
	scoreboard: str = ""
	""" The {ns}.special.<scoreboard> objective holding the ticks left of one that lasts per player (TIMED_POWERUPS). """
	bossbar_id: str = ""
	""" The {ns}:<bossbar_id> bossbar name. """
	bb_color: str = ""

	# Relative to {ns}:zombies/powerups/; empty plays the generic level-up chime.
	sound: str = ""
	additional: str = ""
	""" A second sound played simultaneously with `sound`. """
	end_sound: str = ""
	""" Played once when a timed effect expires. """

# Constants
POWERUP_TYPES: dict[str, PowerupType] = {
	"max_ammo":        PowerupType(display="Max Ammo",       color="aqua",         type_num=1, tier="common", sound="max_ammo", additional="max_ammo_additional"),
	"insta_kill":      PowerupType(display="Insta Kill",     color="red",          type_num=2, tier="common", duration=600, scoreboard="instant_kill",  bossbar_id="pu_insta_kill",     bb_color="red",    sound="insta_kill", end_sound="insta_kill_off"),
	"double_points":   PowerupType(display="Double Points",  color="yellow",       type_num=3, tier="common", duration=600, scoreboard="double_points", bossbar_id="pu_double_points",  bb_color="yellow", sound="double_points", end_sound="double_points_off"),
	"carpenter":       PowerupType(display="Carpenter",      color="gold",         type_num=4, tier="common", sound="carpenter"),
	"nuke":            PowerupType(display="Nuke",           color="red",          type_num=5, tier="common", sound="nuke", additional="nuke_additional"),
	"unlimited_ammo":  PowerupType(display="Unlimited Ammo", color="green",        type_num=6, tier="rare",   duration=600, scoreboard="infinite_ammo", bossbar_id="pu_unlimited_ammo", bb_color="green"),
	"random_perk":     PowerupType(display="Random Perk",    color="light_purple", type_num=7, tier="rare",   sound="random_perk"),
	"free_pap":        PowerupType(display="Free PAP",       color="aqua",         type_num=8, tier="rare"),
	"cash_drop":       PowerupType(display="Cash Drop",      color="green",        type_num=9, tier="rare",   sound="bonus_points"),
	"fire_sale":       PowerupType(display="Fire Sale",      color="light_purple", type_num=10, tier="rare",  duration=600, bossbar_id="pu_fire_sale",      bb_color="pink",   sound="fire_sale"),
	"bonfire_sale":    PowerupType(display="Bonfire Sale",   color="gold",         type_num=11, tier="rare",  duration=600, bossbar_id="pu_bonfire_sale",   bb_color="yellow", sound="bonfire_sale"),
}

POWERUP_LIFETIME: int    = 530
""" 26.5 seconds in ticks. """
POWERUP_BLINK_START: int = 200
""" Blink warning when this many ticks remain (~10s). """

TIMED_POWERUPS: dict[str, PowerupType] = {k: v for k, v in POWERUP_TYPES.items() if v.scoreboard}

# Functions
def pu_snd(ns: str, name: str, vol: float = 0.7, pitch: float = 1.0, at_s: bool = False) -> str:
	""" A power-up cue played to every in-game player at their own position.

	Power-ups affect everyone, so every player hears the cue at full volume, however far from the drop.
	`at_s` returns a bare fragment for use after the caller's own `execute if ...`.
	"""
	body = f"as @a[scores={{{ns}.zb.in_game=1..}}] at @s run playsound {ns}:zombies/powerups/{name} ambient @s ~ ~ ~ {vol} {pitch}"
	return body if at_s else f"execute {body}"

def pu_activate_sound(ns: str, v: PowerupType, vol: float = 1.0) -> str:
	""" The activation cue for a power-up, including its "additional" layer when it has one. """
	if not v.sound:
		return f"playsound minecraft:entity.player.levelup ambient @a[scores={{{ns}.zb.in_game=1..}}] ~ ~ ~ 1.0 1.0"
	return pu_snd(ns, v.sound, vol) + (f"\n{pu_snd(ns, v.additional, vol)}" if v.additional else "")

