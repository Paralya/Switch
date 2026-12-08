
# Spleef shop
from stouputils import JsonDict

from ..emit import look_upgrades

SHOVELS: list[JsonDict] = [
	{"model": "minecraft:wooden_shovel", "fr": "Pelle en bois", "en": "Wooden Shovel"},
	{"model": "minecraft:stone_shovel", "fr": "Pelle en pierre", "en": "Stone Shovel"},
	{"model": "minecraft:golden_shovel", "fr": "Pelle en or", "en": "Golden Shovel"},
	{"model": "minecraft:iron_shovel", "fr": "Pelle en fer", "en": "Iron Shovel"},
	{"model": "minecraft:diamond_shovel", "fr": "Pelle en diamant", "en": "Diamond Shovel"},
	{"model": "emerald_shovel", "fr": "Pelle en émeraude", "en": "Emerald Shovel"},
	{"model": "obsidian_shovel", "fr": "Pelle en obsidienne", "en": "Obsidian Shovel"},
	{"model": "topaz_shovel", "fr": "Pelle en topaze", "en": "Topaz Shovel"},
	{"model": "ruby_shovel", "fr": "Pelle en rubis", "en": "Ruby Shovel"},
	{"model": "sapphire_shovel", "fr": "Pelle en saphir", "en": "Sapphire Shovel"},
	{"model": "adamantium_shovel", "fr": "Pelle en adamantium", "en": "Adamantium Shovel"},
]
""" Shovel looks by level, climbing like Infected's swords. A model without a namespace is one of this pack's. """

SHOP: JsonDict = {
	"snow_block": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter votre nombre de blocs de neige a été effectué !",
			"en": "Your purchase for increasing your snow block amount has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter votre nombre de blocs de neige !",
			"en": "You don't have enough money to increase your snow block amount!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de blocs de neige !",
			"en": "You have sold a level of your snow blocks!"
		},
		"upgrade_name": {"fr": "Blocs de neige", "en": "Snow blocks"},
		"icons": ["minecraft:snow_block"],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "4 -> 5 blocs de neige", "en": "4 -> 5 snow blocks"}},
			{"price": 100, "hover_text": {"fr": "5 -> 6 blocs de neige", "en": "5 -> 6 snow blocks"}},
			{"price": 150, "hover_text": {"fr": "6 -> 7 blocs de neige", "en": "6 -> 7 snow blocks"}},
			{"price": 200, "hover_text": {"fr": "7 -> 8 blocs de neige", "en": "7 -> 8 snow blocks"}},
			{"price": 250, "hover_text": {"fr": "8 -> 9 blocs de neige", "en": "8 -> 9 snow blocks"}},
			{"price": 300, "hover_text": {"fr": "9 -> 10 blocs de neige", "en": "9 -> 10 snow blocks"}},
		]
	},
	"powder_snow": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter votre nombre de blocs de neige en poudre a été effectué !",
			"en": "Your purchase for increasing your powder snow block amount has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter votre nombre de poudreuse !",
			"en": "You don't have enough money to increase your powder snow amount!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de poudreuse !",
			"en": "You have sold a level of your powder snow!"
		},
		"upgrade_name": {"fr": "Poudreuse", "en": "Powder snow"},
		"icons": ["minecraft:powder_snow_bucket"],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "4 -> 5 poudreuse", "en": "4 -> 5 powder snow"}},
			{"price": 100, "hover_text": {"fr": "5 -> 6 poudreuse", "en": "5 -> 6 powder snow"}},
			{"price": 150, "hover_text": {"fr": "6 -> 7 poudreuse", "en": "6 -> 7 powder snow"}},
			{"price": 200, "hover_text": {"fr": "7 -> 8 poudreuse", "en": "7 -> 8 powder snow"}},
		]
	},
	"shovel": {
		"ok_messages": {"fr": "Votre pelle a un nouveau look !", "en": "Your shovel has a new look!"},
		"error_messages": {"fr": "Vous n'avez pas assez d'argent pour améliorer votre pelle !", "en": "You don't have enough money to upgrade your shovel!"},
		"downgrade_message": {"fr": "Vous avez vendu un niveau de votre pelle !", "en": "You have sold a level of your shovel!"},
		"upgrade_name": {"fr": "Pelle", "en": "Shovel"},
		"icons": [shovel["model"] for shovel in SHOVELS],
		"upgrades": look_upgrades(SHOVELS, price_step=50),
	},
}
""" Upgrades sold by this mode's shop, collected by the modes registry. """

