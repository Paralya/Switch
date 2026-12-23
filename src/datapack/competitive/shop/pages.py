""" The page of the shop: what it sells and the prices, the gifts, and the way to what the group owns. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..definitions import Trigger
from ..objects.definitions import GOODS
from ..texts import LIGHT_RED, QUIET, button, dialog, message, per_lang, refusal, write_dialog
from ..topaz import TOPAZ, topaz_text
from .prices import FALL, RISE

# Constants
POINT: dict[str, tuple[str, str]] = {
	"fr": ("1 point", "Le prix monte à chaque achat : 1, 2, 4, 8, 12, 16, puis 4 de plus.\nÀ la fin de la session, les Topaz qui restent deviennent des points au même tarif."),
	"en": ("1 point", "The price goes up with each one: 1, 2, 4, 8, 12, 16, then 4 more.\nAt the end of the session, the Topaz left turn into points at the same price."),
}
KEPT: dict[str, str] = {
	"fr": "\nIl reste dans les objets du groupe jusqu'à ce qu'un membre l'utilise.",
	"en": "\nIt stays in the objects of the group until a member uses it.",
}
""" Said of every good, after its rule. """


# Functions
def write_main_page() -> None:
	""" Write shop/open, run from anywhere but a stand, and shop/main, the page every button of the shop comes back to. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	names: tuple[str, ...] = ("point", *(good.key for good in GOODS), "gift")

	# The prices take a color of storage temp.shop, LIGHT_RED for what cannot be bought now
	def sold(name: str, price: str, trigger: int, label: str, tip: JsonDict, colon: str) -> JsonDict:
		return button({"text": f"{label}{colon}", "extra": [{"text": f"$({price})", "color": f"$({name})"}, TOPAZ]}, trigger, tip, 200)

	def page(lang: str) -> JsonDict:
		title, balance, secret, gift, gift_tip, objects, objects_tip = {
			"fr": (
				"Boutique Topaz", "Votre groupe possède $(topaz)$T", "Les autres groupes ne voient ni ce nombre ni vos achats",
				"Donner des Topaz", "À un autre groupe, tant que le classement est affiché", "Vos objets", "Ce que votre groupe a acheté ou gagné aux enchères, à utiliser pendant un vote",
			),
			"en": (
				"Topaz shop", "Your group has $(topaz)$T", "The other groups see neither this number nor what you buy",
				"Give Topaz", "To another group, as long as the ranking shows", "Your objects", "What your group bought or won at the auctions, to use during a vote",
			),
		}[lang]
		moves: str = {"fr": f"\nPrix : +{RISE}$T à chaque achat, -{FALL}$T après chaque partie. Au plus bas : ", "en": f"\nPrice: +{RISE}$T with each purchase, -{FALL}$T after each game. At its lowest: "}[lang]
		colon: str = {"fr": " : ", "en": ": "}[lang]
		return dialog(topaz_text(title), [topaz_text(balance), {"text": secret, "color": QUIET}], [
			sold("point", "price", Trigger.BUY_POINT, POINT[lang][0], topaz_text(POINT[lang][1]), colon),
			*(
				sold(good.key, f"price_{good.key}", Trigger.BUY + rank, good.name(lang), {
					"text": good.rule(lang), "extra": [{"text": KEPT[lang], "color": QUIET}, {**topaz_text(f"{moves}{good.price}$T"), "color": QUIET}],
				}, colon)
				for rank, good in enumerate(GOODS)
			),
			button({**topaz_text(gift), "color": "$(gift)"}, Trigger.CHOOSE_RECEIVER, gift_tip, 200),
			button(objects, Trigger.OBJECTS, objects_tip, 200),
		])

	def color(name: str) -> str:
		price: str = "#price" if name == "point" else f"#price_{name}"
		return f'execute if score #topaz {ns}.competitive >= {price} {ns}.competitive run data modify {store} temp.shop.{name} set value "yellow"'

	write_function(f"{path}/open", f"scoreboard players set @s {ns}.competitive.at_stall 0\nfunction {path}/main")
	write_function(f"{path}/main", f"""
execute unless score #state {ns}.competitive matches 2 run return run function {path}/not_open
execute unless score @s {ns}.competitive.group matches 1.. run return run function {path}/no_group
execute if score @s {ns}.competitive.at_stall matches 1 run return run function {ns}:competitive/stalls/answer
function {ns}:competitive/topaz/read
data modify {store} temp.shop set value {{{",".join(f'{name}:"{LIGHT_RED}"' for name in names)}}}
execute store result {store} temp.shop.topaz int 1 run scoreboard players get #topaz {ns}.competitive
execute store result {store} temp.shop.price int 1 run scoreboard players get #price {ns}.competitive
function {path}/prices/see
{chr(10).join(color(name) for name in names[:-1])}
execute if score #gift {ns}.competitive matches 1.. if score #hidden {ns}.competitive matches 0 run data modify {store} temp.shop.gift set value "white"
function {ns}:competitive/dialog/shop/main
""")
	expensive: dict[str, JsonDict] = {lang: message({"text": text, "color": LIGHT_RED}) for lang, text in (("fr", "En rouge : trop cher pour l'instant"), ("en", "In red: too expensive for now"))}
	write_dialog("shop", fr=page("fr"), en=page("en"), source="temp.shop", fill=(
		per_lang(f"data modify {store} dialog.body append value TEXT", **expensive) + f"\nfunction {path}/add_notice"
	))
	write_function(f"{path}/add_notice", f"""
execute if data {store} temp.notice run data modify {store} dialog.body append from {store} temp.notice
data remove {store} temp.notice
""")
	write_function(f"{path}/not_open", per_lang(
		"title @s actionbar TEXT", fr=refusal("La boutique ouvre au lancement de la session"), en=refusal("The shop opens when the session starts"),
	))
	write_function(f"{path}/no_group", per_lang(
		"title @s actionbar TEXT", fr=refusal("Vous n'avez pas de groupe dans cette session"), en=refusal("You have no group in this session"),
	))
	write_function(f"{path}/is_voting", f"""
scoreboard players set #voting {ns}.competitive 0
execute if score #engine_state {ns}.data matches 2 if score #voting_timer {ns}.data matches 1.. if score #vote_slots {ns}.data matches 1.. run scoreboard players set #voting {ns}.competitive 1
""")

