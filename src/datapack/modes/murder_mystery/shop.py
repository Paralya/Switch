
# Imports
from stouputils import JsonDict

from ..emit import look_upgrades

# Constants
KNIVES: list[JsonDict] = [
	{"model": "minecraft:golden_sword", "fr": "Couteau en or", "en": "Golden knife"},
	{"model": "minecraft:iron_sword", "fr": "Couteau en fer", "en": "Iron knife"},
	{"model": "minecraft:diamond_sword", "fr": "Couteau en diamant", "en": "Diamond knife"},
	{"model": "minecraft:netherite_sword", "fr": "Couteau en netherite", "en": "Netherite knife"},
	{"model": "emerald_sword", "fr": "Couteau en émeraude", "en": "Emerald knife"},
	{"model": "obsidian_sword", "fr": "Couteau en obsidienne", "en": "Obsidian knife"},
	{"model": "topaz_sword", "fr": "Couteau en topaze", "en": "Topaz knife"},
	{"model": "ruby_sword", "fr": "Couteau en rubis", "en": "Ruby knife"},
	{"model": "sapphire_sword", "fr": "Couteau en saphir", "en": "Sapphire knife"},
	{"model": "adamantium_sword", "fr": "Couteau en adamantium", "en": "Adamantium knife"},
]
""" Murderer's knife looks by level. A model without a namespace is one of this pack's. """

BOWS: list[JsonDict] = [
	{"id": "wooden", "name": {"fr": "Arc en bois", "en": "Wooden bow"}, "price": 0, "model": "", "icon": "minecraft:bow"},
	{"id": "stardust", "name": {"en": "Stardust Bow"}, "price": 100, "model": "stardust_bow", "icon": "stardust_bow"},
	{"id": "awakened_stardust", "name": {"en": "Awakened Stardust Bow"}, "price": 250, "model": "awakened_stardust_bow", "icon": "awakened_stardust_bow"},
	{"id": "ultimate", "name": {"en": "Ultimate Bow"}, "price": 500, "model": "ultimate_bow", "icon": "ultimate_bow"},
]
""" Bow looks, priced by rarity, the first one free and kept as vanilla. The skins keep their English names in every language. """

SHOP: JsonDict = {
	"knife": {
		"ok_messages": {"fr": "Votre couteau a un nouveau look !", "en": "Your knife has a new look!"},
		"error_messages": {"fr": "Vous n'avez pas assez d'argent pour améliorer votre couteau !", "en": "You don't have enough money to upgrade your knife!"},
		"downgrade_message": {"fr": "Vous avez vendu un niveau de votre couteau !", "en": "You have sold a level of your knife!"},
		"upgrade_name": {"fr": "Couteau", "en": "Knife"},
		"icons": [knife["model"] for knife in KNIVES],
		"upgrades": look_upgrades(KNIVES, price_step=50),
	},
	"bow": {"upgrade_name": {"fr": "Arc", "en": "Bow"}, "choices": BOWS},
}
""" Upgrades sold by this mode's shop, collected by the modes registry. """

