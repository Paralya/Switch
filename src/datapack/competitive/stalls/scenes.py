""" What each stand is made of, but the players and the groups, who change during a session. """
# Imports
from stewbeet import JsonDict, Mem

from ..ceremony.displays import floats
from ..objects.definitions import OBJECTS, THING, item_snbt
from ..signs import on_signs
from ..texts import LANGS, QUIET, value
from ..topaz import TOPAZ, topaz_text
from .definitions import DOOR, HITBOX, PRICE, TREASURE, Stand
from .displays import COUNTER, PEDESTAL, Alcove, Panel, flat_pose, summon
from .papers import PAPER_STANDS, paper_scene

# Constants
OBJECT_STEP: float = 1.12
""" Between two objects of the auctions. """


# Functions
def stand_scene(stand: Stand) -> list[str]:
	""" Commands that build a stand, to run in the dimension of the map. """
	alcove: Alcove = stand.alcove
	if stand.key in PAPER_STANDS:
		scene = paper_scene(stand)
	elif stand.key == "point":
		scene = podium(alcove)
	elif stand.key == "objects":
		scene = objects(alcove)
	else:
		scene = []

	middle: str = alcove.at(0, COUNTER, 0.12 + HITBOX[0] / 2)
	return [
		*label(stand), *scene,
		f"execute positioned {middle} summon interaction run function {Mem.ctx.project_id}:competitive/stalls/add_hitbox {{trigger:{int(stand.trigger)}}}",
	]


def label(stand: Stand) -> list[str]:
	""" The brass label on the edge of the counter: a name, what it does and its price. """
	panel = Panel(alcove=stand.alcove, up=COUNTER + 0.36, deep=0.44, lean=28)
	name, price = 3.36, 1.3
	if stand.key not in THING and not stand.price:
		return [panel.plate("gold_block", name + 0.68, 0.8, front=-0.02), panel.plate("black_concrete", name + 0.6, 0.72), *label_words(stand, panel, 0)]

	left, right = -price / 2 - 0.03, name / 2 + 0.03
	size, up = (1.6, -0.19) if stand.key in THING else (1.05, -0.13)
	return [
		panel.plate("gold_block", name + price + 0.14, 0.8, front=-0.02),
		panel.plate("black_concrete", name, 0.72, right=left),
		panel.plate("brown_concrete", price, 0.72, right=right),
		*label_words(stand, panel, left),
		on_signs(panel.words("TEXT", size, right=right, up=up, tags=f"price.{stand.key}"), **{lang: price_text(stand, lang) for lang in LANGS}),
	]


def label_words(stand: Stand, panel: Panel, right: float) -> list[str]:
	return [
		on_signs(panel.words("TEXT", 1.1, right=right, up=0.02), **{lang: {**topaz_text(text), "bold": True} for lang, text in stand.title.items()}),
		on_signs(panel.words("TEXT", 0.7, right=right, up=-0.27), **{lang: {"text": text, "color": QUIET} for lang, text in stand.effect.items()}),
	]


def price_text(stand: Stand, lang: str) -> list[object]:
	price: JsonDict = {"text": stand.price[lang]} if stand.price else value(f"#price_{stand.key}")
	return ["", {**price, "color": PRICE, "bold": True}, TOPAZ]


def podium(alcove: Alcove) -> list[str]:
	""" Three steps and a star, for the points, high enough to be seen over the label. """
	floor: float = PEDESTAL + 0.36
	steps: tuple[tuple[str, str, float, float], ...] = (("2", "iron_block", -0.52, 0.42), ("1", "gold_block", 0, 0.62), ("3", "copper_block", 0.52, 0.28))
	return [
		alcove.box("polished_deepslate", 1.8, 0.36, 0.8, up=PEDESTAL, deep=1.5),
		*(alcove.box(block, 0.52, height, 0.62, up=floor, deep=1.5, right=right) for _, block, right, height in steps),
		*(
			Panel(alcove=alcove, up=floor + height / 2 - 0.13, deep=1.18, right=right).words({"text": place, "bold": True}, 1.1)
			for place, _, right, height in steps
		),
		alcove.item('{id:"minecraft:nether_star"}', 1.2, up=104.1, deep=1.5, tags="lift.point"),
	]


def objects(alcove: Alcove) -> list[str]:
	""" The objects of the auctions, each on its own plinth. """
	commands: list[str] = []
	for rank, thing in enumerate(OBJECTS):
		right: float = (rank - (len(OBJECTS) - 1) / 2) * OBJECT_STEP
		names: dict[str, str] = {lang: thing.name(lang).replace("Collier ", "Collier\n").replace("Immunity ", "Immunity\n") for lang in LANGS}
		commands += [
			alcove.box("polished_blackstone", 0.86, 1.1, 0.7, up=COUNTER, deep=1.45, right=right),
			alcove.box("gold_block", 0.94, 0.06, 0.78, up=COUNTER + 1.1, deep=1.45, right=right),
			alcove.item(thing.snbt(), 0.85, up=103.7, deep=1.45, right=right, tags="lift.objects", more=',item_display:"gui"'),
			on_signs(
				Panel(alcove=alcove, up=102.94, deep=1.07, right=right).words("TEXT", 0.5, up=-0.12 if "\n" in names["fr"] else -0.06),
				**{lang: {"text": name, "color": thing.color, "bold": True} for lang, name in names.items()},
			),
		]
	return commands


def signs() -> list[str]:
	""" The name of the shop over the way in, and the Topaz at the end of the aisle, which glows through the walls. """
	x, y, z = TREASURE

	def text(place: str, size: float, **words: JsonDict) -> str:
		return on_signs(summon("text_display", place, 90, "", f"line_width:2000,background:0,shadow:true,text:TEXT,{flat_pose(size)}"), **words)

	def plate(front: float, up: float, width: float, height: float, block: str) -> str:
		""" A thin block across the way in, whose middle is there. """
		return summon("block_display", f"{front} {up - height / 2} {z - width / 2}", 0, "", (
			f'block_state:"minecraft:{block}",transformation:{{translation:[0f,0f,0f],scale:{floats(0.06, height, width)},left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}'
		))

	names: dict[str, JsonDict] = {lang: {"text": name, "color": "#FFB347", "bold": True} for lang, name in (("fr", "BOUTIQUE TOPAZ"), ("en", "TOPAZ SHOP"))}
	return [
		plate(DOOR[0] + 0.05, DOOR[1], 6.5, 1.12, "gold_block"), plate(DOOR[0], DOOR[1], 6.36, 0.98, "black_concrete"),
		text(f"{DOOR[0] - 0.03} {DOOR[1] - 0.33} {z}", 2.5, **names),
		summon("item_display", f"{x} {y} {z}", 90, "turning", f"item:{item_snbt('topaz')},Glowing:1b,glow_color_override:16753478,{flat_pose(3.4)}"),
		text(f"{x - 0.6} {y + 2.25} {z}", 3, **names),
		text(f"{x - 0.6} {y + 1.8} {z}", 1.3, fr={"text": "Cliquez sur un stand pour acheter"}, en={"text": "Click a stand to buy"}),
	]

