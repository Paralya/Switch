""" What a player looks at in the shop: what a stand does and its price above their hotbar, in their language, and what it sells which rises.

The score {ns}.competitive.looked_at is the trigger a click would send, 0 when they look at no stand.
"""
# Imports
from stewbeet import JsonDict, Mem, TextComponent, write_function

from ..objects.definitions import GOODS
from ..texts import LANGS, LIGHT_RED, QUIET, per_lang, refusal, value
from ..topaz import TOPAZ, topaz_text
from .definitions import LIFTS, PRICE, STAND, STANDS
from .displays import shown

# Constants
type Lines = dict[str, list[TextComponent]]

COST: str = "COST"
""" Stands for the price in a line. """

RISING: tuple[str, ...] = ("point", "objects")
""" The stands whose goods rise. """


# Functions
def write_gaze() -> None:
	write_look()
	write_lines()
	write_lift()


def write_look() -> None:
	""" Write stalls/look and stalls/look_away, run by the hitboxes, then stalls/line/main, what the player reads. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"
	looked_at: str = f"@s {ns}.competitive.looked_at"
	write_function(f"{path}/look", f"""
$scoreboard players set {looked_at} $(trigger)
playsound minecraft:block.amethyst_cluster.step ambient @s ~ ~ ~ 0.3 1.7
scoreboard players set @s {ns}.competitive.note 0
function {path}/line/main
""")
	write_function(f"{path}/look_away", f"$execute if score {looked_at} matches $(trigger) run scoreboard players set {looked_at} 0")
	write_function(f"{path}/line/main", f"""
execute unless score #state {ns}.competitive matches 2 run return run function {ns}:competitive/shop/not_open
execute unless score @s {ns}.competitive.group matches 1.. run return run function {ns}:competitive/shop/no_group
function {ns}:competitive/topaz/read
function {ns}:competitive/shop/prices/see
{chr(10).join(f"execute if score {looked_at} matches {int(stand.trigger)} run return run function {path}/line/{stand.key}" for stand in STANDS)}
""")


def write_lines() -> None:
	""" Write stalls/line/<key> for each stand. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls/line"
	write_sale("point", "#price", {
		"fr": ["+1 point pour ", COST, ", plus cher la prochaine fois"], "en": ["+1 point for ", COST, ", more expensive next time"],
	})
	for good in GOODS:
		write_sale(good.key, f"#price_{good.key}", {"fr": [f"Acheter {good.bought_fr} pour ", COST], "en": [f"Buy {good.bought_en} for ", COST]})

	write_function(f"{path}/gift", f"execute if score #hidden {ns}.competitive matches 1 run return run function {path}/frozen\n" + per_lang(
		"title @s actionbar TEXT",
		fr=["", topaz_text("Donner des Topaz à un autre groupe"), quiet("   Encore "), value("#gift"), TOPAZ, quiet(" à donner")],
		en=["", topaz_text("Give Topaz to another group"), quiet("   "), value("#gift"), TOPAZ, quiet(" left to give")],
	))
	write_function(f"{path}/frozen", per_lang(
		"title @s actionbar TEXT",
		fr=refusal("Les dons sont fermés depuis que le classement est caché"), en=refusal("Gifts are closed since the ranking is hidden"),
	))
	write_function(f"{path}/objects", f"function {ns}:competitive/objects/read\n" + per_lang(
		"title @s actionbar TEXT",
		fr=["Voir les objets de votre groupe", quiet("   Il en possède "), value("#owned")],
		en=["See the objects of your group", quiet("   It has "), value("#owned")],
	))


def write_sale(name: str, price: str, texts: Lines) -> None:
	""" Write line/<name>, a sentence then what the group has, the price in red when that is too little.

	Args:
		price: The fake player that holds it.
		texts: The sentence in each language, COST standing for the price.
	"""
	ns: str = Mem.ctx.project_id
	balance: dict[str, JsonDict] = {"fr": quiet("   Votre groupe possède "), "en": quiet("   Your group has ")}

	def line(test: str, color: str) -> str:
		cost: list[TextComponent] = [{**value(price), "color": color}, TOPAZ]
		commands: str = per_lang("title @s actionbar TEXT", **{
			lang: ["", *(part for word in texts[lang] for part in (cost if word == COST else [word])), balance[lang], value("#topaz"), TOPAZ] for lang in LANGS
		})
		return commands.replace("execute if", f"execute {test} score #topaz {ns}.competitive >= {price} {ns}.competitive if")

	write_function(f"{ns}:competitive/stalls/line/{name}", f"{line('if', PRICE)}\n{line('unless', LIGHT_RED)}")


def quiet(text: str) -> JsonDict:
	return {"text": text, "color": QUIET}


def write_lift() -> None:
	""" Write stalls/lift/main, which raises what a stand sells while a player looks at it: #lift_<key> is how many of LIFTS it went up. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls/lift"

	def move(key: str, level: int, test: str, height: float, to: int) -> str:
		viewers: str = f"@a[tag=!detached,scores={{{ns}.competitive.looked_at={int(STAND[key].trigger)}}}]"
		return f"execute if score #lift_{key} {ns}.competitive matches {level} {test} entity {viewers} run function {path}/move {{key:{key},height:{height},level:{to}}}"

	top: int = len(LIFTS)
	write_function(f"{path}/main", "\n".join(
		line for key in RISING for line in (
			*(move(key, level, "if", LIFTS[level], level + 1) for level in reversed(range(top))),
			*(move(key, level, "unless", -LIFTS[level - 1], level - 1) for level in range(1, top + 1)),
		)
	))
	write_function(f"{path}/move", f"$scoreboard players set #lift_$(key) {ns}.competitive $(level)\n$execute as {shown('lift.$(key)')} at @s run tp @s ~ ~$(height) ~")
	write_function(f"{path}/reset", "\n".join(f"scoreboard players set #lift_{key} {ns}.competitive 0" for key in RISING))

