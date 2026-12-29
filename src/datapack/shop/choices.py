""" Shop upgrades made of choices: the player buys looks one by one and wears one of them, such as a kart model or a firework colour.

A choice upgrade is {"upgrade_name": {...}, "choices": [{"id": "oak", "name": {"fr": ..., "en": ...}, "price": 0, "icon": "minecraft:oak_boat"}, ...]},
a choice may also name the "credit" of its model, shown when hovering it, and the upgrade a "preview" height in pixels to show the hovered choice that big.
The score {ns}.<shop>.<upgrade> holds the index of the choice worn, 0 by default, so the first choice should be free.
A bought choice sets {ns}.<shop>.<upgrade>.<choice id> to 1.
"""
# Imports
import stouputils as stp
from stewbeet import JsonDict, Mem, write_function

from .shared_memory import (
	LANGUAGE_SCORES,
	REFUND_PERCENTAGE,
	SELL_OFFSET,
	SELL_TEXT,
	VIEW_OFFSET,
	WEAR_OFFSET,
	first_counters,
	get_money,
	icon,
	shop_label,
)

# Constants
PAGE_SIZE: int = 18
""" Choices listed on one page of the chat, as many as the advancements of a /succes page. """
TEXTS: dict[str, dict[str, str]] = {
	"fr": {"bought": "acheté et équipé !", "poor": "Vous n'avez pas assez d'argent pour X !","sold": "vendu !", "worn": "équipé !",
		"wear": "Cliquez pour équiper", "wearing": "Équipé", "see": "Voir", "see_hover": "Voir les choix", "back": "Retour", "back_hover": "Revenir à la boutique",
		"previous": "Page précédente", "next": "Page suivante"},
	"en": {"bought": "bought and worn!", "poor": "You don't have enough money for X!","sold": "sold!", "worn": "worn!",
		"wear": "Click to wear", "wearing": "Worn", "see": "See", "see_hover": "See the choices", "back": "Back", "back_hover": "Back to the shop",
		"previous": "Previous page", "next": "Next page"},
}
""" Words of the choice pages, per language. """


# Functions
def choice_objectives(shop_name: str, upgrade_id: str, data: JsonDict) -> list[str]:
	""" The objective of the choice worn, then one per choice that has a price. """
	ns: str = Mem.ctx.project_id
	worn: str = f"{ns}.{shop_name}.{upgrade_id}"
	return [worn, *(f"{worn}.{choice['id']}" for choice in data["choices"] if choice["price"])]


def views(shop_dict: JsonDict, mini: int) -> list[tuple[str, JsonDict, int, int]]:
	""" Every page of choices of a shop as (upgrade id, upgrade, trigger value of its first choice, page), its index being the view number. """
	return [
		(upgrade_id, data, counter, page)
		for upgrade_id, data, counter in first_counters(shop_dict, mini) if "choices" in data
		for page in range(-(-len(data["choices"]) // PAGE_SIZE))
	]


def write_choice_trades(path: str, shop_name: str, upgrade_id: str, data: JsonDict, first_counter: int) -> None:
	""" Write the buying, wearing and selling of every choice of an upgrade, `first_counter + k` buying choice k. """
	ns: str = Mem.ctx.project_id
	trigger: str = f"if score @s {ns}.trigger.shop matches"
	worn: str = f"{ns}.{shop_name}.{upgrade_id}"
	last_counter: int = first_counter + len(data["choices"]) - 1

	write_function(path, f"\n# {data['upgrade_name']['en']}")
	for k, choice in enumerate(data["choices"]):
		counter: int = first_counter + k
		owned: str = f"{worn}.{choice['id']}"
		price: int = choice["price"]
		if not price:
			write_function(path, f"execute {trigger} {counter + WEAR_OFFSET} store success score #success {ns}.data run scoreboard players set @s {worn} {k}")
			continue
		write_function(path, f"""
execute {trigger} {counter} unless score @s {owned} matches 1 if score @s {ns}.money matches {price}.. store success score #success {ns}.data run function {ns}:engine/spend_money {{amount:{price}}}
execute {trigger} {counter} if score #success {ns}.data matches 1.. run scoreboard players set @s {owned} 1
execute {trigger} {counter} if score #success {ns}.data matches 1.. run scoreboard players set @s {worn} {k}
execute {trigger} {counter + WEAR_OFFSET} if score @s {owned} matches 1 store success score #success {ns}.data run scoreboard players set @s {worn} {k}
execute {trigger} {counter + SELL_OFFSET} if score @s {owned} matches 1 store success score #success {ns}.data run function {ns}:engine/refund_money {{amount:{int(price * REFUND_PERCENTAGE)}}}
execute {trigger} {counter + SELL_OFFSET} if score #success {ns}.data matches 1.. run scoreboard players set @s {owned} 0
execute {trigger} {counter + SELL_OFFSET} if score #success {ns}.data matches 1.. if score @s {worn} matches {k} run scoreboard players set @s {worn} 0""")

	write_function(path, f"""
execute {trigger} {first_counter}..{last_counter} if score #success {ns}.data matches 1.. run function {ns}:sounds/shop/buy
execute {trigger} {first_counter}..{last_counter} if score #success {ns}.data matches 0 run function {ns}:sounds/shop/refused
execute {trigger} {first_counter + WEAR_OFFSET}..{last_counter + WEAR_OFFSET} if score #success {ns}.data matches 1.. run playsound item.armor.equip_generic ambient @s
execute {trigger} {first_counter + SELL_OFFSET}..{last_counter + SELL_OFFSET} if score #success {ns}.data matches 1.. run function {ns}:sounds/shop/sell
""")


def write_choice_views(shop_name: str, shop_dict: JsonDict, mini: int) -> None:
	""" Send every action on a choice, and every page click, to the page that lists the choice, before the shop's own menu would show. """
	ns: str = Mem.ctx.project_id
	trigger: str = f"if score @s {ns}.trigger.shop matches"
	menu: str = f"{ns}:shop/translations/{shop_name}"
	for view, (upgrade_id, data, first_counter, page) in enumerate(views(shop_dict, mini)):
		first: int = first_counter + page * PAGE_SIZE
		last: int = first_counter + min(len(data["choices"]), (page + 1) * PAGE_SIZE) - 1
		function: str = f"{menu}/{upgrade_id}_{page}"
		write_function(menu, f"""
execute {trigger} {mini + VIEW_OFFSET + view} run return run function {function}
execute {trigger} {first}..{last} run return run function {function}
execute {trigger} {first + SELL_OFFSET}..{last + SELL_OFFSET} run return run function {function}
execute {trigger} {first + WEAR_OFFSET}..{last + WEAR_OFFSET} run return run function {function}""")
		pages: int = -(-len(data["choices"]) // PAGE_SIZE)
		for lang_id in LANGUAGE_SCORES:
			write_page(function, shop_name, upgrade_id, data, first_counter, page, pages, mini, view, lang_id)
		write_function(function, f"function {ns}:sounds/shop/page")


def write_page(path: str, shop_name: str, upgrade_id: str, data: JsonDict, first_counter: int, page: int, pages: int, mini: int, view: int, lang_id: str) -> None:
	""" Write one page of choices in one language: its header, its choices, then the buttons to the pages around and to the menu. """
	ns: str = Mem.ctx.project_id
	lang_score, lang_name, label, buy_text, _ = LANGUAGE_SCORES[lang_id]
	selector: str = f"@s[scores={{{ns}.lang={lang_score}}}]"
	name: str = data["upgrade_name"].get(lang_id, data["upgrade_name"]["en"])
	header: JsonDict = {"text": "[", "color": "yellow", "extra": [shop_label(label, shop_name, lang_id, "yellow"), "] ", {"text": f"{name} {page + 1}/{pages}", "color": "aqua"}]}
	write_function(path, f"# {lang_name}\ntellraw {selector} {stp.json_dump(header, max_level=0)[:-1]}")
	shown: range = range(page * PAGE_SIZE, min(len(data["choices"]), (page + 1) * PAGE_SIZE))
	for k in shown:
		write_choice_messages(path, data["choices"][k], first_counter + k, lang_id, selector)
	for k in shown:
		write_choice_line(path, shop_name, upgrade_id, data, k, first_counter + k, lang_id, selector, buy_text)

	texts: dict[str, str] = TEXTS[lang_id]
	previous: list[JsonDict] = [clickable(f"[< Page {page}] ", "aqua", mini + VIEW_OFFSET + view - 1, tip(texts["previous"]))] if page else []
	following: list[JsonDict] = [clickable(f"[Page {page + 2} >] ", "aqua", mini + VIEW_OFFSET + view + 1, tip(texts["next"]))] if page + 1 < pages else []
	navigation: list[JsonDict | str] = ["",*previous, *following, clickable(f"[{texts['back']}]", "gold", mini, tip(texts["back_hover"]))]
	write_function(path, f"tellraw {selector} {stp.json_dump(navigation, max_level=0)[:-1]}")


def write_choice_messages(path: str, choice: JsonDict, counter: int, lang_id: str, selector: str) -> None:
	""" Write what a player reads after buying, selling or wearing this choice. """
	ns: str = Mem.ctx.project_id
	trigger: str = f"if score @s {ns}.trigger.shop matches"
	name: str = choice["name"].get(lang_id, choice["name"]["en"])
	texts: dict[str, str] = TEXTS[lang_id]
	write_function(path, f"""
execute {trigger} {counter} if score #success {ns}.data matches 1.. run tellraw {selector} {{"text":"{name} {texts['bought']}","color":"green"}}
execute {trigger} {counter} if score #success {ns}.data matches 0 run tellraw {selector} {{"text":"{texts['poor'].replace('X', name)}","color":"red"}}
execute {trigger} {counter + SELL_OFFSET} if score #success {ns}.data matches 1.. run tellraw {selector} {{"text":"{name} {texts['sold']}","color":"green"}}
execute {trigger} {counter + WEAR_OFFSET} if score #success {ns}.data matches 1.. run tellraw {selector} {{"text":"{name} {texts['worn']}","color":"green"}}""")


def write_choice_line(path: str, shop_name: str, upgrade_id: str, data: JsonDict, k: int, counter: int, lang_id: str, selector: str, buy_text: str) -> None:
	""" Write the line of choice k: worn, wearable on a click, or to buy. """
	ns: str = Mem.ctx.project_id
	worn: str = f"{ns}.{shop_name}.{upgrade_id}"
	choice: JsonDict = data["choices"][k]
	name: str = choice["name"].get(lang_id, choice["name"]["en"])
	price: int = choice["price"]
	texts: dict[str, str] = TEXTS[lang_id]

	# The gray [+] keeps the [-] away from the place of the button that was clicked to buy
	sell: list[JsonDict] = [{"text": " [+]", "color": "gray"}, {
		"text": " [-]", "color": "red",
		"click_event": {"action": "run_command", "command": f"/trigger {ns}.trigger.shop set {counter + SELL_OFFSET}"},
		"hover_event": {"action": "show_text", "value": [{"text": f"{SELL_TEXT[lang_id]} {int(price * REFUND_PERCENTAGE)}", "color": "yellow"}, get_money()[lang_id]]},
	}] if price else []
	def hover(text: str, color: str) -> JsonDict:
		credit: list[JsonDict] = [{"text": f"\nMade by {choice['credit']}", "color": "gold"}] if "credit" in choice else []
		if "preview" not in data:
			return {"action": "show_text", "value": ["", icon(choice["icon"], height=16), {"text": f" {name}", "color": "white"}, *credit, {"text": f"\n{text}", "color": color}]}
		# The picture hangs from the first line over blank ones, tooltip lines being 10 pixels apart
		picture: JsonDict = {**icon(choice["icon"], height=data["preview"]), "ascent": 8}
		return {"action": "show_text", "value": ["", picture, "\n" * -(-(data["preview"] - 8) // 10), {"text": name, "color": "white"}, *credit, {"text": f"\n{text}", "color": color}]}
	wearing: list[JsonDict | str] = [
		"", {"text": "✔", "color": "green", "bold": True, "font": "minecraft:uniform"},
		{"text": "", "color": "green", "extra": [" ", icon(choice["icon"]), f" {name}"], "hover_event": hover(texts["wearing"], "green")}, *sell,
	]
	wearable: list[JsonDict] = [{**clickable("", "aqua", counter + WEAR_OFFSET, hover(texts["wear"], "yellow")), "extra": [icon(choice["icon"]), f" {name}"]}, *sell]
	write_function(path, f"execute if score @s {worn} matches {k} run tellraw {selector} {stp.json_dump(wearing, max_level=0)[:-1]}")
	if not price:
		write_function(path, f"execute unless score @s {worn} matches {k} run tellraw {selector} {stp.json_dump(wearable, max_level=0)[:-1]}")
		return
	owned: str = f"{worn}.{choice['id']}"
	to_buy: list[JsonDict] = [{"text": "", "color": "gray", "extra": [icon(choice["icon"]), f" {name}"], "hover_event": hover(buy_text.replace("X", str(price)), "yellow")}, {
		"text": " [+]", "color": "green",
		"click_event": {"action": "run_command", "command": f"/trigger {ns}.trigger.shop set {counter}"},
		"hover_event": {"action": "show_text", "value": [{"text": buy_text.replace("X", str(price)), "color": "yellow"}, get_money()[lang_id]]},
	}]
	write_function(path, f"execute unless score @s {worn} matches {k} if score @s {owned} matches 1 run tellraw {selector} {stp.json_dump(wearable, max_level=0)[:-1]}")
	write_function(path, f"execute unless score @s {owned} matches 1 run tellraw {selector} {stp.json_dump(to_buy, max_level=0)[:-1]}")


def write_choice_summary(path: str, shop_name: str, upgrade_id: str, data: JsonDict, view_trigger: int, lang_id: str, selector: str) -> None:
	""" Write the menu line of a choice upgrade: the picture of the choice worn and the upgrade's name, like a level line, then the choice's name and a button to its first page. """
	ns: str = Mem.ctx.project_id
	name: str = data["upgrade_name"].get(lang_id, data["upgrade_name"]["en"])
	for k, choice in enumerate(data["choices"]):
		line: list[JsonDict] = [
			{"text": "", "color": "aqua", "extra": [icon(choice["icon"]), f" {name}"]}, {"text": " | ", "bold": True, "color": "dark_gray"},
			{"text": choice["name"].get(lang_id, choice["name"]["en"]), "color": "white"},
			clickable(f" [{TEXTS[lang_id]['see']}]", "gold", view_trigger, tip(TEXTS[lang_id]["see_hover"])),
		]
		write_function(path, f"execute if score @s {ns}.{shop_name}.{upgrade_id} matches {k} run tellraw {selector} {stp.json_dump(line, max_level=0)[:-1]}")


def clickable(text: str, color: str, trigger_value: int, hover_event: JsonDict) -> JsonDict:
	""" A text component that sets the shop trigger when clicked, with a hover telling what the click does. """
	ns: str = Mem.ctx.project_id
	return {"text": text, "color": color, "click_event": {"action": "run_command", "command": f"/trigger {ns}.trigger.shop set {trigger_value}"}, "hover_event": hover_event}


def tip(text: str) -> JsonDict:
	return {"action": "show_text", "value": {"text": text, "color": "gray"}}

