
# Spectres Game shop
from stouputils import JsonDict

# Shared TNT upgrade tiers (identical for the Spectre and Visible TNT shops)
TNT_UPGRADES: list[JsonDict] = [
	{"price": 50, "hover_text": {"fr": "3 -> 4 TNT", "en": "3 -> 4 TNT"}},
	{"price": 100, "hover_text": {"fr": "4 -> 5 TNT", "en": "4 -> 5 TNT"}},
	{"price": 150, "hover_text": {"fr": "5 -> 6 TNT", "en": "5 -> 6 TNT"}},
]

SHOP: JsonDict = {
	"sp_arrows": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter le nombre de fleches pour votre classe Spectre a été effectué !",
			"en": "Your purchase for upgrading the number of arrows for your Spectre class has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter le nombre de fleches pour votre classe Spectre !",
			"en": "You don't have enough money to upgrade the number of arrows for your Spectre class!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de fleches pour votre classe Spectre !",
			"en": "You have sold a level of arrows for your Spectre class!"
		},
		"upgrade_name": {"fr": "Nombre de fleches (spectre)", "en": "Number of arrows (spectre)"},
		"icons": ["minecraft:arrow"],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "24 -> 26 fleches", "en": "24 -> 26 arrows"}},
			{"price": 100, "hover_text": {"fr": "26 -> 28 fleches", "en": "26 -> 28 arrows"}},
			{"price": 150, "hover_text": {"fr": "28 -> 30 fleches", "en": "28 -> 30 arrows"}},
			{"price": 200, "hover_text": {"fr": "30 -> 32 fleches", "en": "30 -> 32 arrows"}},
			{"price": 250, "hover_text": {"fr": "32 -> 34 fleches", "en": "32 -> 34 arrows"}},
			{"price": 300, "hover_text": {"fr": "34 -> 36 fleches", "en": "34 -> 36 arrows"}},
			{"price": 350, "hover_text": {"fr": "36 -> 38 fleches", "en": "36 -> 38 arrows"}},
			{"price": 400, "hover_text": {"fr": "38 -> 40 fleches", "en": "38 -> 40 arrows"}},
			{"price": 450, "hover_text": {"fr": "40 -> 42 fleches", "en": "40 -> 42 arrows"}},
		]
	},
	"sp_tnt": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter le nombre de TNT pour votre classe Spectre a été effectué !",
			"en": "Your purchase for upgrading the number of TNT for your Spectre class has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter le nombre de TNT pour votre classe Spectre !",
			"en": "You don't have enough money to upgrade the number of TNT for your Spectre class!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de TNT pour votre classe Spectre !",
			"en": "You have sold a level of TNT for your Spectre class!"
		},
		"upgrade_name": {"fr": "Nombre de TNT (spectre)", "en": "Number of TNT (spectre)"},
		"icons": ["minecraft:tnt"],
		"upgrades": TNT_UPGRADES,
	},
	"vi_arrows": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter le nombre de fleches pour votre classe Visible a été effectué !",
			"en": "Your purchase for upgrading the number of arrows for your Visible class has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter le nombre de fleches pour votre classe Visible !",
			"en": "You don't have enough money to upgrade the number of arrows for your Visible class!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de fleches pour votre classe Visible !",
			"en": "You have sold a level of arrows for your Visible class!"
		},
		"upgrade_name": {"fr": "Nombre de fleches (visible)", "en": "Number of arrows (visible)"},
		"icons": ["minecraft:arrow"],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "16 -> 18 fleches", "en": "16 -> 18 arrows"}},
			{"price": 100, "hover_text": {"fr": "18 -> 20 fleches", "en": "18 -> 20 arrows"}},
			{"price": 150, "hover_text": {"fr": "20 -> 22 fleches", "en": "20 -> 22 arrows"}},
			{"price": 200, "hover_text": {"fr": "22 -> 24 fleches", "en": "22 -> 24 arrows"}},
			{"price": 250, "hover_text": {"fr": "24 -> 26 fleches", "en": "24 -> 26 arrows"}},
			{"price": 300, "hover_text": {"fr": "26 -> 28 fleches", "en": "26 -> 28 arrows"}},
			{"price": 350, "hover_text": {"fr": "28 -> 30 fleches", "en": "28 -> 30 arrows"}},
			{"price": 400, "hover_text": {"fr": "30 -> 32 fleches", "en": "30 -> 32 arrows"}},
		]
	},
	"vi_tnt": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter le nombre de TNT pour votre classe Visible a été effectué !",
			"en": "Your purchase for upgrading the number of TNT for your Visible class has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter le nombre de TNT pour votre classe Visible !",
			"en": "You don't have enough money to upgrade the number of TNT for your Visible class!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de TNT pour votre classe Visible !",
			"en": "You have sold a level of TNT for your Visible class!"
		},
		"upgrade_name": {"fr": "Nombre de TNT (visible)", "en": "Number of TNT (visible)"},
		"icons": ["minecraft:tnt"],
		"upgrades": TNT_UPGRADES,
	},
}

""" Upgrades sold by this mode's shop, collected by the modes registry. """

