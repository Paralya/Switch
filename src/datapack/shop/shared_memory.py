
# Imports
from stewbeet import JsonDict, Mem

from ..cosmetics.main import SHOP as COSMETICS_SHOP
from ..modes import MODE_SHOPS

# Constants
STAR: str = "✮"
def get_money() -> dict[str, JsonDict]:
	""" Money JSON text components (per language), reading the sapphire count from storage. """
	ns: str = Mem.ctx.project_id
	return {
		"fr": {"nbt":"SapphireFR","storage":f"{ns}:main","interpret":True},
		"en": {"nbt":"SapphireEN","storage":f"{ns}:main","interpret":True}
	}
def icon(item: str, height: int = 8) -> JsonDict:
	""" A picture of the item, made a font glyph by StewBeet's auto.text_renders, in pure white so the line's colour does not tint it. """
	return {"render": item, "height": height, "color": "#FFFFFF", "shadow_color": 0}
REFUND_PERCENTAGE: float = 0.8
""" Players get 80% of the upgrade cost back when selling. """
SELL_TEXT: dict[str, str] = {"fr": "Vendre pour", "en": "Sell for"}
""" Label of the refund line in the sell button hover, per language. """
LANGUAGE_SCORES: dict[str, tuple[int, str, str, str, str]] = {
	"fr": (0, "French", "Boutique cosmétique X", "Acheter pour X", "Accéder à la boutique cosmétique X"),
	"en": (1, "English", "X Cosmetic Shop", "Buy for X", "Access the X cosmetic shop")
}

def shop_label(label: str, shop_name: str, lang_id: str, color: str) -> JsonDict:
	""" A label of LANGUAGE_SCORES with the mode's own name in place of X, read in this language from the minigames storage, or Switch for the cosmetics shop. """
	ns: str = Mem.ctx.project_id
	before, after = label.split("X")
	name: JsonDict = {"text": "Switch"} if shop_name == "cosmetics" else {"nbt": f'minigames[{{id:"{shop_name}"}}].name_{lang_id}', "storage": f"{ns}:main", "interpret": True}
	return {"text": before, "color": color, "extra": [name, after]}
SHEEPWARS_CHOOSE_KIT: dict[str, str] = {
	"fr": "Sélectionnez un kit en cliquant sur le nom !",
	"en": "Select a kit by clicking on the name!"
}
SHEEPWARS_KIT_HOVER: dict[str, tuple[str, str]] = {
	"fr": ("Cliquez pour choisir ce kit", "Kit choisi"),
	"en": ("Click to choose this kit", "Kit chosen")
}
""" Hover of a kit name, per language: (while not chosen, once chosen). """
SHEEPWARS_RANDOM_KIT: dict[str, tuple[str, str, str]] = {
	"fr": ("Vous n'avez choisi aucun kit, en voici un au hasard pour cette partie :", "[Choisir mon kit]", "Cliquez pour ouvrir la boutique et choisir votre kit"),
	"en": ("You have not chosen a kit, here is a random one for this game:", "[Choose my kit]", "Click to open the shop and choose your kit")
}
""" Message of a player who chose no kit, per language: (before the kit, button, hover of the button). """
SHEEPWARS_KIT_OFFSET: int = 50
SHOP_ORDER: tuple[str, ...] = ("pitchout", "infected", "spleef", "sheepwars", "spectres_game")
""" Frozen display order of the minigame shops.

A shop's rank drives its trigger score range (see get_shop_range), which is what a player's click sends, so reordering this changes the generated commands.
A shop missing here is appended last.
"""

def ordered_shops() -> dict[str, dict[str, JsonDict]]:
	""" Every mode shop in display order, then the cosmetics shop of the whole server.

	Returns:
		dict[str, dict[str, JsonDict]]: Mode id, or "cosmetics", -> its upgrades
	"""
	listed: list[str] = [name for name in SHOP_ORDER if name in MODE_SHOPS]
	return {**{name: MODE_SHOPS[name] for name in listed + [name for name in MODE_SHOPS if name not in SHOP_ORDER]}, "cosmetics": COSMETICS_SHOP}

# Function paths, relative to the project namespace (e.g. f"{ns}:{LOAD_PATH}")
LOAD_PATH: str = "shop/_load"
TRIGGER_PATH: str = "shop/trigger"
USERNAME_CHANGE_PATH: str = "player/username_change/update_shops"
INITIALIZE_SHOP_SCORES_PATH: str = "shop/initialize_shop_scores"
RESET_SHOP_SCORES_PATH: str = "shop/reset_shop_scores"

PRESTIGE_TRIGGER: int = 500
""" Trigger value of the prestige page, the next one asking for the ceremony and the one after giving it up. """

SHOP_MAX_SIZE: int = 1000
""" Trigger values of one shop: its menu, then one per upgrade and one per choice. """
SELL_OFFSET: int = 100000
""" Added to the trigger value that buys an upgrade or a choice to sell it back. """
WEAR_OFFSET: int = 200000
""" Added to a choice's trigger value to wear it. """
VIEW_OFFSET: int = 300000
""" Added to the shop's first trigger value and a view number to show that page of choices. """

def first_counters(shop_dict: JsonDict, mini: int) -> list[tuple[str, JsonDict, int]]:
	""" Each upgrade of a shop with the trigger value that buys it, or that buys its first choice, the next choices following.

	>>> first_counters({"boots": {"upgrades": []}, "kart": {"choices": [{}, {}, {}]}, "empty": {}, "pearl": {"upgrades": []}}, 100)
	[('boots', {'upgrades': []}, 101), ('kart', {'choices': [{}, {}, {}]}, 102), ('pearl', {'upgrades': []}, 105)]
	"""
	counters: list[tuple[str, JsonDict, int]] = []
	counter: int = mini + 1
	for upgrade_id, data in shop_dict.items():
		if data:
			counters.append((upgrade_id, data, counter))
			counter += len(data["choices"]) if "choices" in data else 1
	return counters

def get_shop_range(index: int) -> tuple[int, int]:
	""" First and last trigger values of the shop at this rank of ordered_shops(), the first one opening its menu.

	>>> get_shop_range(0)
	(1000, 1999)
	"""
	mini: int = SHOP_MAX_SIZE * (index + 1)
	return (mini, mini + SHOP_MAX_SIZE - 1)

