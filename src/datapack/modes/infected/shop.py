
# Infected shop
from stouputils import JsonDict

CUSTOM_TIERS: tuple[str, ...] = ("emerald", "obsidian", "topaz", "ruby", "sapphire", "adamantium")
""" Materials of the project past diamond, in the order the sword and armor levels climb. """

SHOP: JsonDict = {
	"sword": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer votre épée a été effectué !",
			"en": "Your purchase for upgrading your sword has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer votre épée !",
			"en": "You don't have enough money to upgrade your sword!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre épée !",
			"en": "You have sold a level of your sword!"
		},
		"upgrade_name": {"fr": "Épée", "en": "Sword"},
		"icons": [*(f"minecraft:{tier}_sword" for tier in ("wooden", "stone", "golden", "iron", "diamond")), *(f"{tier}_sword" for tier in CUSTOM_TIERS)],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "Épée en bois (4.00) -> Épée en pierre (4.05)", "en": "Wooden sword (4.00) -> Stone sword (4.05)"}},
			{"price": 100, "hover_text": {"fr": "Épée en pierre (4.05) -> Épée en or (4.10)", "en": "Stone sword (4.05) -> Golden sword (4.10)"}},
			{"price": 150, "hover_text": {"fr": "Épée en or (4.10) -> Épée en fer (4.15)", "en": "Golden sword (4.10) -> Iron sword (4.15)"}},
			{"price": 200, "hover_text": {"fr": "Épée en fer (4.15) -> Épée en diamant (4.20)", "en": "Iron sword (4.15) -> Diamond sword (4.20)"}},
			{"price": 250, "hover_text": {"fr": "Épée en diamant (4.20) -> Épée en émeraude (4.25)", "en": "Diamond sword (4.20) -> Emerald sword (4.25)"}},
			{"price": 300, "hover_text": {"fr": "Épée en émeraude (4.25) -> Épée en obsidienne (4.30)", "en": "Emerald sword (4.25) -> Obsidian sword (4.30)"}},
			{"price": 350, "hover_text": {"fr": "Épée en obsidienne (4.30) -> Épée en topaz (4.35)", "en": "Obsidian sword (4.30) -> Topaz sword (4.35)"}},
			{"price": 400, "hover_text": {"fr": "Épée en topaz (4.35) -> Épée en rubis (4.40)", "en": "Topaz sword (4.35) -> Ruby sword (4.40)"}},
			{"price": 450, "hover_text": {"fr": "Épée en rubis (4.40) -> Épée en saphir (4.45)", "en": "Ruby sword (4.40) -> Sapphire sword (4.45)"}},
			{"price": 500, "hover_text": {"fr": "Épée en saphir (4.45) -> Épée en adamantium (4.50)", "en": "Sapphire sword (4.45) -> Adamantium sword (4.50)"}},
		]
	},
	"armor": {
		"ok_messages": {
			"fr": "Votre achat pour améliorer votre armure a été effectué !",
			"en": "Your purchase for upgrading your armor has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour améliorer votre armure !",
			"en": "You don't have enough money to upgrade your armor!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre armure !",
			"en": "You have sold a level of your armor!"
		},
		"upgrade_name": {"fr": "Armure", "en": "Armor"},
		"icons": [*(f"minecraft:{tier}_chestplate" for tier in ("leather", "chainmail", "golden", "iron", "diamond")), *(f"{tier}_chestplate" for tier in CUSTOM_TIERS)],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "Armure en cuir (4.00) -> Armure en maille (4.05)", "en": "Leather armor (4.00) -> Chainmail armor (4.05)"}},
			{"price": 100, "hover_text": {"fr": "Armure en maille (4.05) -> Armure en or (4.10)", "en": "Chainmail armor (4.05) -> Golden armor (4.10)"}},
			{"price": 150, "hover_text": {"fr": "Armure en or (4.10) -> Armure en fer (4.15)", "en": "Gold armor (4.10) -> Iron armor (4.15)"}},
			{"price": 200, "hover_text": {"fr": "Armure en fer (4.15) -> Armure en diamant (4.20)", "en": "Iron armor (4.15) -> Diamond armor (4.20)"}},
			{"price": 250, "hover_text": {"fr": "Armure en diamant (4.20) -> Armure en émeraude (4.25)", "en": "Diamond armor (4.20) -> Emerald armor (4.25)"}},
			{"price": 300, "hover_text": {"fr": "Armure en émeraude (4.25) -> Armure en obsidienne (4.30)", "en": "Emerald armor (4.25) -> Obsidian armor (4.30)"}},
			{"price": 350, "hover_text": {"fr": "Armure en obsidienne (4.30) -> Armure en topaz (4.35)", "en": "Obsidian armor (4.30) -> Topaz armor (4.35)"}},
			{"price": 400, "hover_text": {"fr": "Armure en topaz (4.35) -> Armure en rubis (4.40)", "en": "Topaz armor (4.35) -> Ruby armor (4.40)"}},
			{"price": 450, "hover_text": {"fr": "Armure en rubis (4.40) -> Armure en saphir (4.45)", "en": "Ruby armor (4.40) -> Sapphire armor (4.45)"}},
			{"price": 500, "hover_text": {"fr": "Armure en saphir (4.45) -> Armure en adamantium (4.50)", "en": "Sapphire armor (4.45) -> Adamantium armor (4.50)"}},
		]
	},
	"zombie_speed": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter votre vitesse en zombie a été effectué !",
			"en": "Your purchase for increasing your zombie speed has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter votre vitesse en zombie !",
			"en": "You don't have enough money to increase your zombie speed!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre vitesse en zombie !",
			"en": "You have sold a level of your zombie speed!"
		},
		"upgrade_name": {"fr": "Vitesse en zombie", "en": "Zombie speed"},
		"icons": ["minecraft:sugar"],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "15% de vitesse -> 16% de vitesse", "en": "15% speed -> 16% speed"}},
			{"price": 100, "hover_text": {"fr": "16% de vitesse -> 17% de vitesse", "en": "16% speed -> 17% speed"}},
			{"price": 150, "hover_text": {"fr": "17% de vitesse -> 18% de vitesse", "en": "17% speed -> 18% speed"}},
			{"price": 200, "hover_text": {"fr": "18% de vitesse -> 19% de vitesse", "en": "18% speed -> 19% speed"}},
			{"price": 250, "hover_text": {"fr": "19% de vitesse -> 20% de vitesse", "en": "19% speed -> 20% speed"}},
			{"price": 300, "hover_text": {"fr": "20% de vitesse -> 21% de vitesse", "en": "20% speed -> 21% speed"}},
			{"price": 350, "hover_text": {"fr": "21% de vitesse -> 22% de vitesse", "en": "21% speed -> 22% speed"}},
			{"price": 400, "hover_text": {"fr": "22% de vitesse -> 23% de vitesse", "en": "22% speed -> 23% speed"}},
			{"price": 450, "hover_text": {"fr": "23% de vitesse -> 24% de vitesse", "en": "23% speed -> 24% speed"}},
			{"price": 500, "hover_text": {"fr": "24% de vitesse -> 25% de vitesse", "en": "24% speed -> 25% speed"}},
		]
	},
	"zombie_strength": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter votre force en zombie a été effectué !",
			"en": "Your purchase for increasing your zombie strength has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter votre force en zombie !",
			"en": "You don't have enough money to increase your zombie strength!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre force en zombie !",
			"en": "You have sold a level of your zombie strength!"
		},
		"upgrade_name": {"fr": "Force en zombie", "en": "Zombie strength"},
		"icons": ["minecraft:rotten_flesh"],
		"upgrades": [
			{"price": 50, "hover_text": {"fr": "2.80 -> 2.85 dégâts par coup", "en": "2.80 -> 2.85 damage per hit"}},
			{"price": 100, "hover_text": {"fr": "2.85 -> 2.90 dégâts par coup", "en": "2.85 -> 2.90 damage per hit"}},
			{"price": 150, "hover_text": {"fr": "2.90 -> 2.95 dégâts par coup", "en": "2.90 -> 2.95 damage per hit"}},
			{"price": 200, "hover_text": {"fr": "2.95 -> 3.00 dégâts par coup", "en": "2.95 -> 3.00 damage per hit"}},
			{"price": 250, "hover_text": {"fr": "3.00 -> 3.05 dégâts par coup", "en": "3.00 -> 3.05 damage per hit"}},
			{"price": 300, "hover_text": {"fr": "3.05 -> 3.10 dégâts par coup", "en": "3.05 -> 3.10 damage per hit"}},
			{"price": 350, "hover_text": {"fr": "3.10 -> 3.15 dégâts par coup", "en": "3.10 -> 3.15 damage per hit"}},
			{"price": 400, "hover_text": {"fr": "3.15 -> 3.20 dégâts par coup", "en": "3.15 -> 3.20 damage per hit"}},
		]
	},
	"zombie_jump": {
		"ok_messages": {
			"fr": "Votre achat pour augmenter votre hauteur de saut en zombie a été effectué !",
			"en": "Your purchase for increasing your zombie jump height has been completed!"
		},
		"error_messages": {
			"fr": "Vous n'avez pas assez d'argent pour augmenter votre hauteur de saut en zombie !",
			"en": "You don't have enough money to increase your zombie jump height!"
		},
		"downgrade_message": {
			"fr": "Vous avez vendu un niveau de votre hauteur de saut en zombie !",
			"en": "You have sold a level of your zombie jump height!"
		},
		"upgrade_name": {"fr": "Hauteur de saut en zombie", "en": "Zombie jump height"},
		"icons": ["minecraft:rabbit_foot"],
		"upgrades": [
			{"price": 200, "hover_text": {"en": "Jump boost 1 -> Jump boost 2"}},
		]
	},
}

""" Upgrades sold by this mode's shop, collected by the modes registry. """

