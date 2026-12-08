
# Sheepwars shop
from stouputils import JsonDict

SHOP: JsonDict = {
	"chosen_kit": {},
	"kit_health": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer le kit 'Plus de vie' a été effectué !",
			"en": "Your purchase for upgrading the 'More health' kit has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer le kit 'Plus de vie' !",
			"en": "You don't have enough money to upgrade the 'More health' kit!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre kit 'Plus de vie' !",
			"en": "You have sold a level of your 'More health' kit!"
		},
		"upgrade_name": {"fr": "Kit 'Plus de vie'", "en": "Kit 'More health'"},
		"icons": ["minecraft:golden_apple"],
		"upgrades": [
			{"price": 100, "hover_text": {"fr": "10.5 -> 11.0 coeurs", "en": "10.5 -> 11.0 hearts"}},
			{"price": 150, "hover_text": {"fr": "11.0 -> 11.5 coeurs", "en": "11.0 -> 11.5 hearts"}},
			{"price": 200, "hover_text": {"fr": "11.5 -> 12.0 coeurs", "en": "11.5 -> 12.0 hearts"}},
			{"price": 250, "hover_text": {"fr": "12.0 -> 12.5 coeurs", "en": "12.0 -> 12.5 hearts"}},
		]
	},
	"kit_bow": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer le kit 'Arc' a été effectué !",
			"en": "Your purchase for upgrading the 'Bow' kit has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer le kit 'Arc' !",
			"en": "You don't have enough money to upgrade the 'Bow' kit!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre kit 'Arc' !",
			"en": "You have sold a level of your 'Bow' kit!"
		},
		"upgrade_name": {"fr": "Kit 'Arc amélioré'", "en": "Kit 'Better Bow'"},
		"icons": ["minecraft:bow"],
		"upgrades": [
			{"price": 100, "hover_text": {"fr": "1.1 -> 1.2 dégâts par flèche", "en": "1.1 -> 1.2 damage per arrow"}},
			{"price": 150, "hover_text": {"fr": "1.2 -> 1.3 dégâts par flèche", "en": "1.2 -> 1.3 damage per arrow"}},
			{"price": 200, "hover_text": {"fr": "1.3 -> 1.4 dégâts par flèche", "en": "1.3 -> 1.4 damage per arrow"}},
			{"price": 250, "hover_text": {"fr": "1.4 -> 1.5 dégâts par flèche", "en": "1.4 -> 1.5 damage per arrow"}},
		]
	},
	"kit_sword": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer le kit 'Épée améliorée' a été effectué !",
			"en": "Your purchase for upgrading the 'Better Sword' kit has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer le kit 'Épée améliorée' !",
			"en": "You don't have enough money to upgrade the 'Better Sword' kit!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre kit 'Épée améliorée' !",
			"en": "You have sold a level of your 'Better Sword' kit!"
		},
		"upgrade_name": {"fr": "Kit 'Épée améliorée'", "en": "Kit 'Better Sword'"},
		"icons": ["minecraft:iron_sword"],
		"upgrades": [
			{"price": 100, "hover_text": {"fr": "4.2 -> 4.4 dégâts par coup", "en": "4.2 -> 4.4 damage per hit"}},
			{"price": 150, "hover_text": {"fr": "4.4 -> 4.6 dégâts par coup", "en": "4.4 -> 4.6 damage per hit"}},
			{"price": 200, "hover_text": {"fr": "4.6 -> 4.8 dégâts par coup", "en": "4.6 -> 4.8 damage per hit"}},
			{"price": 250, "hover_text": {"fr": "4.8 -> 5.0 dégâts par coup", "en": "4.8 -> 5.0 damage per hit"}},
		]
	},
	"kit_more_sheep": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer le kit 'Plus de moutons' a été effectué !",
			"en": "Your purchase for upgrading the 'More sheep' kit has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer le kit 'Plus de moutons' !",
			"en": "You don't have enough money to upgrade the 'More sheep' kit!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre kit 'Plus de moutons' !",
			"en": "You have sold a level of your 'More sheep' kit!"
		},
		"upgrade_name": {"fr": "Kit 'Plus de moutons'", "en": "Kit 'More sheep'"},
		"icons": ["minecraft:white_wool"],
		"upgrades": [
			{"price": 100, "hover_text": {"fr": "+20% -> +40% de moutons", "en": "+20% -> +40% of sheeps"}},
			{"price": 150, "hover_text": {"fr": "+40% -> +60% de moutons", "en": "+40% -> +60% of sheeps"}},
			{"price": 200, "hover_text": {"fr": "+60% -> +80% de moutons", "en": "+60% -> +80% of sheeps"}},
			{"price": 250, "hover_text": {"fr": "+80% -> +100% de moutons", "en": "+80% -> +100% of sheeps"}},
		]
	},
	"kit_builder": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer le kit 'Builder' a été effectué !",
			"en": "Your purchase for upgrading the 'Builder' kit has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer le kit 'Builder' !",
			"en": "You don't have enough money to upgrade the 'Builder' kit!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre kit 'Builder' !",
			"en": "You have sold a level of your 'Builder' kit!"
		},
		"upgrade_name": {"fr": "Kit 'Builder'", "en": "Kit 'Builder'"},
		"icons": ["minecraft:bricks"],
		"upgrades": [
			{"price": 100, "hover_text": {"fr": "5 -> 6 briques, 2 TNT", "en": "5 -> 6 bricks, 2 TNT"}},
			{"price": 150, "hover_text": {"fr": "6 -> 7 briques, 2 -> 3 TNT", "en": "6 -> 7 bricks, 2 -> 3 TNT"}},
			{"price": 200, "hover_text": {"fr": "7 -> 9 briques, 3 TNT", "en": "7 -> 9 bricks, 3 TNT"}},
			{"price": 250, "hover_text": {"fr": "9 -> 10 briques, 3 -> 4 TNT", "en": "9 -> 10 bricks, 3 -> 4 TNT"}},
		]
	},
	"kit_mobility": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer le kit 'Mobilité' a été effectué !",
			"en": "Your purchase for upgrading the 'Mobility' kit has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer le kit 'Mobilité' !",
			"en": "You don't have enough money to upgrade the 'Mobility' kit!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre kit 'Mobilité' !",
			"en": "You have sold a level of your 'Mobility' kit!"
		},
		"upgrade_name": {"fr": "Kit 'Mobilité'", "en": "Kit 'Mobility'"},
		"icons": ["minecraft:feather"],
		"upgrades": [
			{"price": 100, "hover_text": {"fr": "10% -> 20% de vitesse, feather falling I", "en": "10% -> 20% speed, feather falling I"}},
			{"price": 150, "hover_text": {"fr": "20% -> 30% de vitesse, feather falling I -> II", "en": "20% -> 30% speed, feather falling I -> II"}},
			{"price": 200, "hover_text": {"fr": "30% -> 40% de vitesse, feather falling II", "en": "30% -> 40% speed, feather falling II"}},
			{"price": 250, "hover_text": {"fr": "40% -> 50% de vitesse, feather falling II -> III", "en": "40% -> 50% speed, feather falling II -> III"}},
		]
	},
	"kit_armored_sheep": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer le kit 'Mouton blindé' a été effectué !",
			"en": "Your purchase for upgrading the 'Armored sheep' kit has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer le kit 'Mouton blindé' !",
			"en": "You don't have enough money to upgrade the 'Armored sheep' kit!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre kit 'Mouton blindé' !",
			"en": "You have sold a level of your 'Armored sheep' kit!"
		},
		"upgrade_name": {"fr": "Kit 'Mouton blindé'", "en": "Kit 'Armored sheep'"},
		"icons": ["minecraft:iron_chestplate"],
		"upgrades": [
			{"price": 100, "hover_text": {"fr": "20% -> 40% de vie supplémentaire pour les moutons", "en": "20% -> 40% additional health for sheeps"}},
			{"price": 150, "hover_text": {"fr": "40% -> 60% de vie supplémentaire pour les moutons", "en": "40% -> 60% additional health for sheeps"}},
			{"price": 200, "hover_text": {"fr": "60% -> 80% de vie supplémentaire pour les moutons", "en": "60% -> 80% additional health for sheeps"}},
			{"price": 250, "hover_text": {"fr": "80% -> 100% de vie supplémentaire pour les moutons", "en": "80% -> 100% additional health for sheeps"}},
		]
	},
}

""" Upgrades sold by this mode's shop, collected by the modes registry. """

