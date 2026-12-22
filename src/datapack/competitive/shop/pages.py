""" The pages of the shop: the goods and their prices, then the game or the player a purchase applies to. """
# Imports
from stewbeet import JsonDict, Mem, TextComponent, write_function

from ..definitions import Trigger
from ..texts import LANGS, button, dialog, message, per_lang, trigger_command, write_dialog
from ..topaz import TOPAZ, topaz_text
from ..vote import SLOTS
from .common import EFFECTS
from .prices import FALL, RISE, START_PRICES


# Functions
def write_main_page() -> None:
	""" Write shop/main, the page every button of the shop comes back to. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	refusals: str = per_lang("title @s actionbar TEXT", fr={"text": "La boutique ouvre au lancement de la session", "color": "red"}, en={"text": "The shop opens when the session starts", "color": "red"})

	# The labels take a color of storage temp.shop, gray for what cannot be bought now
	goods: tuple[tuple[str, Trigger, dict[str, tuple[str, str]]], ...] = (
		("point", Trigger.BUY_POINT, {
			"fr": ("1 point", "Le prix monte à chaque achat : 1, 2, 4, 8, 12, 16, puis 4 de plus.\nÀ la fin, les Topaz qui restent deviennent des points au même tarif."),
			"en": ("1 point", "The price goes up with each one: 1, 2, 4, 8, 12, 16, then 4 more.\nAt the end, the Topaz left turn into points at the same price."),
		}),
		("curse", Trigger.CHOOSE_VICTIM, {
			"fr": ("Vote négatif", "Le vote du joueur de votre choix compte -1 au lieu de +1.\nExemple : un jeu a 4 votes, la victime vote pour lui et il passe à 3.\nElle ne le découvre qu'à la révélation."),
			"en": ("Negative vote", "The vote of the player you choose counts -1 instead of +1.\nExample: a game has 4 votes, the victim votes for it and it falls to 3.\nThey only learn it when the votes are revealed."),
		}),
		("double", Trigger.BUY_DOUBLE, {"fr": ("Double vote", "Votre vote compte 2 fois, pour ce vote seulement."), "en": ("Double vote", "Your vote counts twice, for this vote only.")}),
		("triple", Trigger.BUY_TRIPLE, {"fr": ("Triple vote", "Votre vote compte 3 fois, pour ce vote seulement."), "en": ("Triple vote", "Your vote counts 3 times, for this vote only.")}),
		("boost", Trigger.CHOOSE_BOOSTED, {
			"fr": ("Votes d'un jeu x2", "Tous les votes du jeu de votre choix sont doublés."),
			"en": ("Votes of a game x2", "Every vote of the game you choose is doubled."),
		}),
		("halve", Trigger.CHOOSE_HALVED, {
			"fr": ("Votes d'un jeu divisés par 2", "Le total du jeu de votre choix est divisé par 2, arrondi en dessous."),
			"en": ("Votes of a game halved", "The total of the game you choose is divided by 2, rounded down."),
		}),
	)

	def tip(name: str, lang: str, text: str) -> JsonDict:
		if name not in START_PRICES:
			return topaz_text(text)
		moves: str = {
			"fr": f"\nPrix : +{RISE} à chaque achat, tous groupes confondus, -{FALL} après chaque partie. Au plus bas : {START_PRICES[name]}.",
			"en": f"\nPrice: +{RISE} with each purchase of any group, -{FALL} after each game. At its lowest: {START_PRICES[name]}.",
		}[lang]
		return {"text": text, "extra": [{"text": moves, "color": "gray"}]}

	def page(lang: str) -> JsonDict:
		title, body, gift, gift_tip = {
			"fr": ("Boutique Topaz", "Votre groupe a $(topaz) Topaz. Les autres groupes ne voient ni ce nombre ni vos achats.", "Donner des Topaz", "À un autre groupe, tant que le classement est affiché."),
			"en": ("Topaz shop", "Your group has $(topaz) Topaz. The other groups see neither this number nor what you buy.", "Give Topaz", "To another group, as long as the ranking shows."),
		}[lang]
		return dialog(topaz_text(title), [topaz_text(body)], [
			*(button({"text": f"{texts[lang][0]} : " if lang == "fr" else f"{texts[lang][0]}: ", "color": f"$({name})", "extra": [price_of(name), TOPAZ]}, trigger, tip(name, lang, texts[lang][1]), 200) for name, trigger, texts in goods),
			button({**topaz_text(gift), "color": "$(gift)"}, Trigger.CHOOSE_RECEIVER, gift_tip, 200),
		])

	during_vote: str = f"if score #voting {ns}.competitive matches 1 "

	def color(name: str) -> str:
		condition, price = (during_vote, f"#price_{name}") if name in START_PRICES else ("", "#price")
		return f"execute {condition}if score #topaz {ns}.competitive >= {price} {ns}.competitive run data modify {store} temp.shop.{name} set value \"white\""

	write_function(f"{path}/main", f"""
execute unless score #state {ns}.competitive matches 2 run return run function {path}/not_open
execute unless score @s {ns}.competitive.group matches 1.. run return run function {path}/no_group
function {ns}:competitive/topaz/read
function {path}/is_voting
data modify {store} temp.shop set value {{{",".join(f'{name}:"dark_gray"' for name in (*(good[0] for good in goods), "gift"))}}}
execute store result {store} temp.shop.topaz int 1 run scoreboard players get #topaz {ns}.competitive
execute store result {store} temp.shop.price int 1 run scoreboard players get #price {ns}.competitive
function {path}/prices/see
{chr(10).join(color(name) for name, _, _ in goods)}
execute if score #gift {ns}.competitive matches 1.. if score #hidden {ns}.competitive matches 0 run data modify {store} temp.shop.gift set value "white"
function {ns}:competitive/dialog/shop/main
""")
	closed: dict[str, JsonDict] = {
		"fr": message({"text": "En gris : trop cher, ou réservé aux moments de vote.", "color": "gray"}),
		"en": message({"text": "In gray: too expensive, or only sold during a vote.", "color": "gray"}),
	}
	write_dialog("shop", fr=page("fr"), en=page("en"), source="temp.shop", fill=(
		per_lang(f"data modify {store} dialog.body append value TEXT", **closed) + f"\nfunction {path}/add_notice"
	))
	write_function(f"{path}/add_notice", f"""
execute if data {store} temp.notice run data modify {store} dialog.body append from {store} temp.notice
data remove {store} temp.notice
""")
	write_function(f"{path}/not_open", refusals)
	write_function(f"{path}/no_group", per_lang("title @s actionbar TEXT", fr={"text": "Vous n'avez pas de groupe dans cette session", "color": "red"}, en={"text": "You have no group in this session", "color": "red"}))
	write_function(f"{path}/is_voting", f"""
scoreboard players set #voting {ns}.competitive 0
execute if score #engine_state {ns}.data matches 2 if score #voting_timer {ns}.data matches 1.. if score #vote_slots {ns}.data matches 1.. run scoreboard players set #voting {ns}.competitive 1
""")


def price_of(good: str) -> str:
	""" Macro value of the price of a good, for a dialog that reads storage temp.shop. """
	return f"$(price_{good})" if good in START_PRICES else "$(price)"


def write_pages() -> None:
	""" Write the pages that choose a game, a player or an amount, whose buttons are added when they open. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	back: dict[str, JsonDict] = {lang: button(label, Trigger.SHOP) for lang, label in (("fr", "Retour"), ("en", "Back"))}

	def page(name: str, fr: tuple[str, str], en: tuple[str, str], fill: str, good: str = "") -> None:
		""" Texts are (title, body), which the price of the good follows. """
		def body(text: str, price: str) -> TextComponent:
			return ["", text, f" {price} : " if price == "Prix" else f" {price}: ", {"text": price_of(good), "color": "yellow"}, TOPAZ] if good else text

		write_dialog(name, fr=dialog(topaz_text(fr[0]), [body(fr[1], "Prix")], [], 2, back["fr"]), en=dialog(topaz_text(en[0]), [body(en[1], "Price")], [], 2, back["en"]), fill=fill, source="temp.shop" if good else "")

	# The effects on the vote only open while one is running, and a page with no button would not show
	in_session: str = f"""
execute unless score #state {ns}.competitive matches 2 run return run function {path}/main
execute unless score @s {ns}.competitive.group matches 1.. run return run function {path}/main"""
	open_vote: str = f"""{in_session}
function {path}/is_voting
execute if score #voting {ns}.competitive matches 0 run function {path}/notice/closed
execute if score #voting {ns}.competitive matches 0 run return run function {path}/main"""
	for effect, name, fr, en in (
		(EFFECTS[0], "choose_boosted", ("Votes doublés", "Pour quel jeu ?"), ("Doubled votes", "For which game?")),
		(EFFECTS[1], "choose_halved", ("Votes divisés par 2", "Pour quel jeu ?"), ("Halved votes", "For which game?")),
	):
		page(name, fr, en, "\n".join(
			f"execute if data storage {ns}:main selections[{slot - 1}] run function {path}/add_game {{index:{slot - 1},trigger:{effect.trigger + slot}}}" for slot in range(1, SLOTS + 1)
		), effect.name)
		write_function(f"{path}/{name}", f"{open_vote}\nfunction {path}/prices/see\nfunction {ns}:competitive/dialog/{name}/main")
	write_function(f"{path}/add_game", f"""
$data modify {store} temp.button set value {{label:"",width:200,action:{{type:"run_command",command:"{trigger_command("$(trigger)")}"}}}}
{chr(10).join(f"$execute if score @s {ns}.lang matches {score} run data modify {store} temp.button.label set from storage {ns}:main selections[$(index)].display_name_{lang}" for score, lang in enumerate(LANGS))}
data modify {store} dialog.actions append from {store} temp.button
""")

	others: str = f"function {ns}:competitive/dialog/players/list_others {{color:\"yellow\",base:BASE}}"
	page("choose_victim", ("Vote négatif", "Contre qui ?"), ("Negative vote", "Against whom?"), others.replace("BASE", str(int(Trigger.CURSE))), "curse")
	write_function(f"{path}/choose_victim", f"{open_vote}\n{alone_guard()}\nfunction {path}/prices/see\nfunction {ns}:competitive/dialog/choose_victim/main")
	page("choose_receiver", ("Donner des Topaz", "À qui ? Ils iront à tout son groupe."), ("Give Topaz", "To whom? Their whole group receives them."), others.replace("BASE", str(int(Trigger.GIVE_TO))))
	write_function(f"{path}/choose_receiver", f"""{in_session}
execute if score #hidden {ns}.competitive matches 1 run function {path}/notice/frozen
execute if score #hidden {ns}.competitive matches 1 run return run function {path}/main
{alone_guard()}
function {ns}:competitive/dialog/choose_receiver/main
""")


def alone_guard() -> str:
	""" Commands that go back to the shop when there is no other group. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	return f"""
function {ns}:competitive/dialog/players/count_others
execute if score #others {ns}.competitive matches 0 run function {path}/notice/away
execute if score #others {ns}.competitive matches 0 run return run function {path}/main"""

