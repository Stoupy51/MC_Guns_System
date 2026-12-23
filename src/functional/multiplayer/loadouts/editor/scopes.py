""" The scope submenu, whose variant list depends on the gun it was opened from. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import (
	ALL_SCOPE_SUFFIXES,
	COST_PRIMARY_SCOPE,
	COST_SECONDARY_SCOPE,
	SCOPE_NAME_OVERRIDES,
	SCOPE_NAMES,
	TRIG_PRIMARY_SCOPE_BASE,
	TRIG_SECONDARY_SCOPE_BASE,
)
from ....helpers.dialogs import Dialogs
from ....helpers.pictures import picture_labels
from .shared import editor_fn, write_submenu


# Functions
def write_editor_scopes() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	## Scope submenus (variant subsets per gun), each button showing the picked gun with that scope.
	def scope_buttons(field: str, trig_base: int, variants: tuple[str, ...], cost: int, names: dict[str, str]) -> list[str]:
		labels: dict[str, str] = picture_labels({f"$({field}){suffix}": names[suffix] for suffix in variants})
		return [
			Dialogs.trigger_btn(
				label,
				f'{{"text":"{cost} point","color":"gold"}}' if suffix else '{"text":"Free"}',
				trig_base + ALL_SCOPE_SUFFIXES.index(suffix),
			)
			for suffix, label in zip(variants, labels.values(), strict=True)
		]

	mosin_names: dict[str, str] = SCOPE_NAMES | {"_1": SCOPE_NAME_OVERRIDES["mosin_1"]}
	hint: str = f"{COST_PRIMARY_SCOPE} point for a scope, iron sights are free"
	for name, variants, names in (
		("full", ("", "_1", "_2", "_3", "_4"), SCOPE_NAMES),
		("no4", ("", "_1", "_2", "_3"), SCOPE_NAMES),
		("1only", ("", "_1"), mosin_names),
	):
		write_submenu(f"scope_primary_{name}", "Primary Scope", hint, scope_buttons("primary", TRIG_PRIMARY_SCOPE_BASE, variants, COST_PRIMARY_SCOPE, names), columns=1, width=200)
	write_submenu("scope_secondary_4only", "Secondary Scope", hint, scope_buttons("secondary", TRIG_SECONDARY_SCOPE_BASE, ("", "_4"), COST_SECONDARY_SCOPE, SCOPE_NAMES), columns=1, width=200)

	## Scope pick: snapshot, set, commit (overflow keeps iron sights), then the camo dialog.
	def pick_lines(prefix: str, trig_base: int) -> str:
		return "\n".join(
			f'execute if score @s {ns}.player.config matches {trig_base + index} run '
			f'data modify storage {ns}:temp editor merge value {{{prefix}_scope:"{suffix}",{prefix}_scope_name:"{SCOPE_NAMES[suffix]}"}}'
			for index, suffix in enumerate(ALL_SCOPE_SUFFIXES)
		)

	for prefix, trig_base, renames in (
		("primary", TRIG_PRIMARY_SCOPE_BASE, override_lines(ns)),
		("secondary", TRIG_SECONDARY_SCOPE_BASE, ""),
	):
		write_versioned_function(f"multiplayer/editor/pick_{prefix}_scope", f"""
data modify storage {ns}:temp _ed_bak set from storage {ns}:temp editor
{pick_lines(prefix, trig_base)}
{renames}
execute store success score #ed_ok {ns}.data run function {fn}/commit_check

# A denied scope stays on iron sights; camo follows either way.
function {fn}/show_{prefix}_camo_dialog
""")


def override_lines(ns: str) -> str:
	""" Lines renaming the picked primary scope for the guns whose sight is not the one its suffix usually means. """
	return "\n".join(
		f'execute if data storage {ns}:temp editor{{primary:"{gun}",primary_scope:"_{suffix}"}} run '
		f'data modify storage {ns}:temp editor.primary_scope_name set value "{name}"'
		for item, name in SCOPE_NAME_OVERRIDES.items()
		for gun, suffix in [item.rsplit("_", 1)]
	)

