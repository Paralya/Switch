
# Imports
import json

from stewbeet import JsonDict, Mem, write_function

from ..prestige.definitions import PRESTIGE_COST
from .choices import choice_objectives, write_choice_trades
from .display import write_translations
from .shared_memory import (
	INITIALIZE_SHOP_SCORES_PATH,
	LANGUAGE_SCORES,
	LOAD_PATH,
	PRESTIGE_TRIGGER,
	REFUND_PERCENTAGE,
	RESET_SHOP_SCORES_PATH,
	SELL_OFFSET,
	SHEEPWARS_KIT_OFFSET,
	STAR,
	TRIGGER_PATH,
	USERNAME_CHANGE_PATH,
	VIEW_OFFSET,
	WEAR_OFFSET,
	first_counters,
	get_money,
	get_shop_range,
	ordered_shops,
	shop_label,
)

# Constants
INSTANT_GIVES: dict[str, tuple[str, str]] = {
	"infected.sword": ("human", "human_give"),
	"infected.armor": ("human", "human_give"),
	"infected.zombie_speed": ("zombie", "zombie_upgrades"),
	"infected.zombie_jump": ("zombie", "zombie_upgrades"),
}
""" Upgrades a player of a running game gets right away: the team it is for, and the function that gives it. The zombie strength is read at each hit. """


# Functions
def load_username_change(shop_name: str, shop_dict: JsonDict) -> None:
	""" Add lines for the load function, the username change function

	Args:
		shop_name: The name of the shop, e.g. "pitchout"
		shop_dict: The dictionary of the shop, e.g. {"boots": {...}, "ender_pearl": {...}}
	"""
	ns: str = Mem.ctx.project_id
	objectives: list[str] = [
		objective for upgrade_id, data in shop_dict.items()
		for objective in (choice_objectives(shop_name, upgrade_id, data) if "choices" in data else [f"{ns}.{shop_name}.{upgrade_id}"])
	]
	write_function(f"{ns}:{LOAD_PATH}", "\n".join(f"scoreboard objectives add {objective} dummy" for objective in objectives))
	write_function(f"{ns}:{USERNAME_CHANGE_PATH}", "\n".join(
		f"$scoreboard players operation $(username) {objective} = $(old_username) {objective}" for objective in objectives))
	write_function(f"{ns}:{INITIALIZE_SHOP_SCORES_PATH}", "\n".join(
		f"scoreboard players add @s {objective} 0" for objective in objectives))

	# What is free stays chosen: the sheepwars kit, which is no upgrade, and the looks without a price
	for upgrade_id, data in shop_dict.items():
		worn: str = f"{ns}.{shop_name}.{upgrade_id}"
		if "choices" in data:
			free: str = " ".join(f"unless score @s {worn} matches {k}" for k, choice in enumerate(data["choices"]) if not choice["price"])
			write_function(f"{ns}:{RESET_SHOP_SCORES_PATH}", f"execute {free} run scoreboard players set @s {worn} 0")
			write_function(f"{ns}:{RESET_SHOP_SCORES_PATH}", "\n".join(
				f"scoreboard players set @s {owned} 0" for owned in choice_objectives(shop_name, upgrade_id, data)[1:]))
		elif data:
			write_function(f"{ns}:{RESET_SHOP_SCORES_PATH}", f"scoreboard players set @s {worn} 0")


def write_technicals(index: int, shop_name: str, shop_dict: JsonDict) -> None:
	""" Write the technical part of the shop

	Args:
		index:     The index of the shop, e.g. 1 for pitchout
		shop_name: The name of the shop, e.g. "pitchout"
		shop_dict: The dictionary of the shop, e.g. {"boots": {...}, "ender_pearl": {...}}
	"""
	ns: str = Mem.ctx.project_id
	mini: int = get_shop_range(index)[0]
	path: str = f"{ns}:shop/{shop_name}"

	upgrades: list[tuple[str, JsonDict]] = [(upgrade_id, data) for upgrade_id, data in shop_dict.items() if data]

	# Sheepwars upgrades are kits, and clicking a kit's name chooses it
	if shop_name == "sheepwars":
		write_function(path, f"""
# Kit Chosen
scoreboard players add @s {ns}.sheepwars.chosen_kit 0
""")
		for kit in range(1, len(upgrades) + 1):
			write_function(path, f"execute if score @s {ns}.trigger.shop matches {mini + kit + SHEEPWARS_KIT_OFFSET} run scoreboard players set @s {ns}.sheepwars.chosen_kit {kit}")

	for upgrade_id, data, counter in first_counters(shop_dict, mini):
		if "choices" in data:
			write_choice_trades(path, shop_name, upgrade_id, data, counter)
		else:
			write_upgrade_trade(path, shop_name, upgrade_id, data, counter)

	# Call messages
	write_function(path, f"""
# Messages
execute if score @s {ns}.trigger.shop matches {mini} run function {ns}:sounds/shop/page
function {ns}:shop/translations/{shop_name}
""")


def write_upgrade_trade(path: str, shop_name: str, upgrade_id: str, data: JsonDict, counter: int) -> None:
	""" Write the buying and selling of one upgrade.

	Args:
		data:    The upgrade, e.g. {"upgrade_name": {...}, "upgrades": [{"price": 10, ...}, ...]}
		counter: Trigger value that buys a level; counter + SELL_OFFSET sells one back.
	"""
	ns: str = Mem.ctx.project_id
	upgrade_name: str = data["upgrade_name"]["en"]
	sell_counter: int = counter + SELL_OFFSET
	prices: list[int] = [upgrade["price"] for upgrade in data["upgrades"]]
	score: str = f"{ns}.{shop_name}.{upgrade_id}"

	side, give = INSTANT_GIVES.get(f"{shop_name}.{upgrade_id}", ("", ""))
	refresh: str = f"if score #success {ns}.data matches 1.. if entity @s[team={ns}.temp.{side}] run function {ns}:modes/infected/death/{give}"

	# Buying a level costs its price
	write_function(path, f"\n# {upgrade_name}")
	for level, price in enumerate(prices):
		write_function(path, f"execute if score @s {ns}.trigger.shop matches {counter} if score @s {score} matches {level} if score @s {ns}.money matches {price}.. store success score #success {ns}.data run function {ns}:engine/spend_money {{amount:{price}}}")
	write_function(path, f"""
execute if score @s {ns}.trigger.shop matches {counter} if score #success {ns}.data matches 1.. run scoreboard players add @s {score} 1
execute if score @s {ns}.trigger.shop matches {counter} if score #success {ns}.data matches 1.. run function {ns}:sounds/shop/buy
execute if score @s {ns}.trigger.shop matches {counter} if score #success {ns}.data matches 0 run function {ns}:sounds/shop/refused
{f"execute if score @s {ns}.trigger.shop matches {counter} {refresh}" if give else ""}
""")

	# Selling a level refunds part of the price paid for it, the last match staying open-ended
	write_function(path, f"\n# Selling {upgrade_name}")
	for level, price in enumerate(prices, start=1):
		matches: str = f"{level}.." if level == len(prices) else str(level)
		write_function(path, f"execute if score @s {ns}.trigger.shop matches {sell_counter} if score @s {score} matches {matches} store success score #success {ns}.data run function {ns}:engine/refund_money {{amount:{int(price * REFUND_PERCENTAGE)}}}")
	write_function(path, f"""
execute if score @s {ns}.trigger.shop matches {sell_counter} if score #success {ns}.data matches 1.. run scoreboard players remove @s {score} 1
execute if score @s {ns}.trigger.shop matches {sell_counter} if score #success {ns}.data matches 1.. run function {ns}:sounds/shop/sell
{f"execute if score @s {ns}.trigger.shop matches {sell_counter} {refresh}" if give else ""}
""")


# All in one function
def generate_shop(index: int, shop_name: str, shop_dict: JsonDict) -> None:
	""" Generate all the shop files for a specific shop

	Args:
		index:     The index of the shop, e.g. 1 for pitchout
		shop_name: The name of the shop, e.g. "pitchout"
		shop_dict: The dictionary of the shop, e.g. {"boots": {...}, "ender_pearl": {...}}
	"""
	load_username_change(shop_name, shop_dict)
	write_technicals(index, shop_name, shop_dict)
	write_translations(index, shop_name, shop_dict)


def generate_trigger() -> None:
	""" Generate the trigger function """
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:{TRIGGER_PATH}", f"""
# A shop added since the player joined has no scores yet, and its lines test them
function {ns}:{INITIALIZE_SHOP_SCORES_PATH}

# Global shop trigger
scoreboard players set #success {ns}.data 0
scoreboard players operation #money_before {ns}.data = @s {ns}.money
execute if score @s {ns}.trigger.shop matches 1..99 run function {ns}:shop/global
execute if score @s {ns}.trigger.shop matches {PRESTIGE_TRIGGER}..{PRESTIGE_TRIGGER + 2} run function {ns}:prestige/menu

# Minigames shops
""")
	for i, (shop_name, shop_dict) in enumerate(ordered_shops().items()):
		mini, maxi = get_shop_range(i)
		write_function(f"{ns}:{TRIGGER_PATH}", f"execute if score @s {ns}.trigger.shop matches {mini}..{maxi} run function {ns}:shop/{shop_name}")

		# Add trigger handling for sell commands (using counter+SELL_OFFSET), and for wearing a choice and turning its pages
		write_function(f"{ns}:{TRIGGER_PATH}", f"execute if score @s {ns}.trigger.shop matches {mini+SELL_OFFSET}..{maxi+SELL_OFFSET} run function {ns}:shop/{shop_name}")
		if any("choices" in data for data in shop_dict.values()):
			write_function(f"{ns}:{TRIGGER_PATH}", f"execute if score @s {ns}.trigger.shop matches {mini+WEAR_OFFSET}..{maxi+WEAR_OFFSET} run function {ns}:shop/{shop_name}")
			write_function(f"{ns}:{TRIGGER_PATH}", f"execute if score @s {ns}.trigger.shop matches {mini+VIEW_OFFSET}..{maxi+VIEW_OFFSET} run function {ns}:shop/{shop_name}")

	write_function(f"{ns}:{TRIGGER_PATH}", f"""
# What was bought counts toward the next prestige, and what was sold back is taken off
scoreboard players operation @s {ns}.prestige.spent += #money_before {ns}.data
scoreboard players operation @s {ns}.prestige.spent -= @s {ns}.money
execute if entity @s[tag={ns}.prestige.pending] unless score @s {ns}.prestige.spent matches {PRESTIGE_COST}.. run function {ns}:prestige/cancel

# Buying anything ends the shop step of the tutorial, however rich the player is
execute if score @s {ns}.tutorial matches 4 if score @s {ns}.money < #money_before {ns}.data run scoreboard players set @s {ns}.tutorial 5

# If the player bought something, update the stats
execute if score #success {ns}.data matches 1.. run function {ns}:stats/util_update_player
execute if score #success {ns}.data matches 1.. run function {ns}:modes/infected/advancements/maxed_upgrades
execute if score #success {ns}.data matches 1.. run function {ns}:modes/sheepwars/advancements/maxed_upgrades

# Reset the shop trigger score to 0
scoreboard players set @s {ns}.trigger.shop 0
""")


def general_translations() -> None:
	""" Write the general translations of the shop """
	ns: str = Mem.ctx.project_id
		# Write the general shop translations
	path: str = f"{ns}:shop/translations/global"
	for lang_id, (lang_score, lang_name, label, _, access_text) in LANGUAGE_SCORES.items():
		selector: str = f"@s[scores={{{ns}.lang={lang_score}}}]"
		write_function(path, f"""
# {lang_name}
tellraw {selector} [{{"text":"[","color":"#1b1796"}},{{"text":"{label.replace('X', 'Switch')}","color":"blue"}},{{"text":"]","color":"#1b1796"}},{{"text":" - ","color":"blue"}},{{"score":{{"name":"@s","objective":"{ns}.money"}},"color":"blue","underlined":true}},{json.dumps(get_money()[lang_id])},{{"text":"\\n"}}]
""")
		# For each shop, write the access text, the cosmetics shop of the whole server first
		for i, shop_name in sorted(enumerate(ordered_shops()), key=lambda shop: shop[1] != "cosmetics"):
			mini: int = get_shop_range(i)[0]
			is_switch: bool = shop_name == "cosmetics"
			dark, light = ("#B8860B", "gold") if is_switch else ("#1b1796", "blue")
			name: JsonDict = shop_label("X", shop_name, lang_id, light)
			line: list[JsonDict] = [
				{"text": "➤ ", "color": dark, "click_event": {"action": "run_command", "command": f"/trigger {ns}.trigger.shop set {mini}"},
					"hover_event": {"action": "show_text", "value": shop_label(access_text, shop_name, lang_id, "gray")}},
				{"text": "[", "color": dark}, {"text": f"{STAR} ", "color": "yellow", "extra": [name, f" {STAR}"]} if is_switch else name, {"text": "]", "color": dark},
			]
			write_function(path, f"tellraw {selector} {json.dumps(line, ensure_ascii=False)}")

	# Write the empty line
	write_function(path, 'tellraw @s ""')



def write_raw_functions() -> None:
	""" Migrate the 3 hand-authored shop functions and the macro description translation. """
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:shop/global", f"""
function {ns}:sounds/shop/page
function {ns}:shop/translations/global
function {ns}:prestige/shop_line
""")
	write_function(f"{ns}:shop/description", f"""
$function {ns}:shop/translations/description {{id:"$(id)"}}
function {ns}:sounds/shop/page
""")
	write_function(f"{ns}:shop/pitchout", f"""
# Tutorial stuff
execute if score @s {ns}.tutorial matches 3 run scoreboard players set @s {ns}.tutorial 4
""")
	write_function(f"{ns}:shop/translations/description", rf"""
# French
$tellraw @s[scores={{{ns}.lang=0}}] ["\n",{{"nbt":"minigames[{{id:\"$(id)\"}}].lore_fr","storage":"{ns}:main","interpret":true}},"\n"]

# English
$tellraw @s[scores={{{ns}.lang=1}}] ["\n",{{"nbt":"minigames[{{id:\"$(id)\"}}].lore_en","storage":"{ns}:main","interpret":true}},"\n"]
""")

