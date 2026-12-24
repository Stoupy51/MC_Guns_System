""" The perk machines: one model and one gray texture, painted in the colors of each perk with its picture on the sign. """
# Imports
from dataclasses import dataclass

from PIL import Image, ImageChops, ImageColor
from stewbeet import Item, JsonDict, Mem

from ..config.stats.items import ItemBuilder

# Constants
MAIN, SECOND, PASTEL, DEEP = 254, 253, 252, 251
""" Alpha of the pixels of `perk_machine.png` that take the main color, the second one, a pale main one (what glows) and a dark main one (the sign). """
SIGN: tuple[int, int] = (7, 2)
""" Where the 14 by 14 picture of the perk goes. """


# Classes
@dataclass(frozen=True)
class PerkPaint:
	""" Colors of a machine. """
	main: str
	second: str

	@property
	def shades(self) -> dict[int, str]:
		return {
			MAIN: self.main,
			SECOND: self.second,
			PASTEL: mix(self.main, "#FFFFFF", 0.3),
			DEEP: mix(self.main, "#120A1C", 0.35),
		}


# Constants
PERK_MACHINES: dict[str, PerkPaint] = {
	"juggernog":       PerkPaint(main="#C4261F", second="#F1E3BC"),
	"speed_cola":      PerkPaint(main="#4FB32A", second="#F4EDC8"),
	"double_tap":      PerkPaint(main="#EDB91F", second="#8C2F14"),
	"quick_revive":    PerkPaint(main="#37A0DC", second="#F2F7F8"),
	"mule_kick":       PerkPaint(main="#4E8A24", second="#E9B738"),
	"stamin_up":       PerkPaint(main="#E7701E", second="#FBE08A"),
	"phd_flopper":     PerkPaint(main="#7A2FB4", second="#F0C93C"),
	"deadshot":        PerkPaint(main="#3D5B45", second="#74C2A8"),
	"timeslip":        PerkPaint(main="#C03FAE", second="#F6DDF0"),
	"electric_cherry": PerkPaint(main="#2E57C9", second="#EC3F5B"),
	"widows_wine":     PerkPaint(main="#3A3140", second="#C52B32"),
	"dying_wish":      PerkPaint(main="#27459E", second="#EDE8DA"),
	"tombstone":       PerkPaint(main="#80562F", second="#D6C08A"),
	"whos_who":        PerkPaint(main="#1D98A2", second="#E8F4EA"),
}
""" In registration order. The picture of a perk is `perk_icons/<perk>.png`. """
PLAIN: PerkPaint = PerkPaint(main="#8F8A7E", second="#DDD2B2")
""" The machine of no perk, the parent of the others. """


# Functions
def add_perk_machines() -> None:
	""" Paint and register the plain machine, then the one of each perk. """
	paint("perk_machine_plain", PLAIN)
	Item(id="perk_machine", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("perk_machine")))

	for perk_id, colors in PERK_MACHINES.items():
		name: str = f"perk_machine_{perk_id}"
		paint(name, colors, picture=perk_id)
		texture: str = f"{Mem.ctx.project_id}:item/{name}"
		model: JsonDict = {"parent": f"{Mem.ctx.project_id}:item/perk_machine", "textures": {"machine": texture, "particle": texture}}
		Item(id=name, override_model=model)


def paint(name: str, colors: PerkPaint, picture: str = "") -> None:
	""" Write the texture of a machine among those the build reads. """
	folder: str = Mem.ctx.meta["stewbeet"]["textures_folder"]
	with Image.open(f"{folder}/perk_machine.png") as opened:
		gray, marks = opened.convert("RGB"), opened.getchannel("A")

	painted: Image.Image = gray.copy()
	for mark, color in colors.shades.items():
		shade: Image.Image = Image.new("RGB", gray.size, color)
		painted.paste(ImageChops.multiply(gray, shade), mask=marks.point([255 * (value == mark) for value in range(256)]))
	painted.putalpha(marks.point([255 * (value > 0) for value in range(256)]))
	if picture:
		with Image.open(f"{folder}/perk_icons/{picture}.png") as icon:
			painted.alpha_composite(icon.convert("RGBA"), SIGN)

	painted.save(f"{folder}/perk_machines/{name}.png", optimize=True)


def mix(first: str, second: str, part: float) -> str:
	""" Hex color between two others.

	>>> mix("#000000", "#FFFFFF", 0.2)
	'#333333'
	"""
	return "#" + "".join(
		f"{round(a + (b - a) * part):02X}" for a, b in zip(ImageColor.getrgb(first), ImageColor.getrgb(second), strict=True)
	)

