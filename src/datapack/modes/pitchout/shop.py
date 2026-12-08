
# Pitchout shop
from stouputils import JsonDict

SHOP: JsonDict = {
	"boots": {
		"ok_messages": {
			"fr": "Votre achat pour les bottes en cuir a été effectué !",
			"en": "Your purchase for leather boots has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer vos bottes en cuir !",
			"en": "You don't have enough money to upgrade your leather boots!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de durabilité de vos bottes en cuir !",
			"en": "You have sold a durability level of your leather boots!"
		},
		"upgrade_name": {"fr": "Bottes en cuir", "en": "Leather boots"},
		"icons": ["minecraft:leather_boots"],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "5 -> 20 de durabilité", "en": "5 -> 20 durability"}},
			{"price": 100, "hover_text": {"fr": "20 -> 30 de durabilité", "en": "20 -> 30 durability"}},
			{"price": 150, "hover_text": {"fr": "30 -> 40 de durabilité", "en": "30 -> 40 durability"}},
			{"price": 200, "hover_text": {"fr": "40 -> 50 de durabilité", "en": "40 -> 50 durability"}},
			{"price": 250, "hover_text": {"fr": "50 -> 65 de durabilité", "en": "50 -> 65 durability"}},
		]
	},
	"ender_pearl": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter votre nombre d'ender pearls a été effectué !",
			"en": "Your purchase for increasing your ender pearls amount has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter votre nombre d'ender pearls !",
			"en": "You don't have enough money to increase your ender pearls amount!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau d'ender pearls !",
			"en": "You have sold a durability level of your ender pearls!"
		},
		"upgrade_name": {"fr": "Perles de l'end", "en": "Ender pearls"},
		"icons": ["minecraft:ender_pearl"],
		"upgrades": [
			{"price": 80, "hover_text": {"fr": "3 -> 4 ender pearls", "en": "3 -> 4 ender pearls"}},
			{"price": 160, "hover_text": {"fr": "4 -> 5 ender pearls", "en": "4 -> 5 ender pearls"}},
		]
	},
}

""" Upgrades sold by this mode's shop, collected by the modes registry. """

