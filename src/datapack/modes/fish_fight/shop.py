
# Imports
from stouputils import JsonDict

from ..emit import look_upgrades

# Constants
FISHES: list[JsonDict] = [
	{"model": "minecraft:tropical_fish", "fr": "Poisson tropical", "en": "Tropical fish"},
	{"model": "minecraft:cod", "fr": "Morue", "en": "Cod"},
	{"model": "minecraft:salmon", "fr": "Saumon", "en": "Salmon"},
	{"model": "minecraft:cooked_cod", "fr": "Morue cuite", "en": "Cooked cod"},
	{"model": "minecraft:cooked_salmon", "fr": "Saumon cuit", "en": "Cooked salmon"},
	{"model": "minecraft:pufferfish", "fr": "Bubulle", "en": "Bubulle"},
]
""" Looks of the Fishy Fish by level, topped by Bubulle the pufferfish, the server's mascot. """

SHOP: JsonDict = {
	"fish": {
		"ok_messages": {"fr": "Votre poisson a un nouveau look !", "en": "Your fish has a new look!"},
		"error_messages": {"fr": "Vous n'avez pas assez d'argent pour améliorer votre poisson !", "en": "You don't have enough money to upgrade your fish!"},
		"downgrade_message": {"fr": "Vous avez vendu un niveau de votre poisson !", "en": "You have sold a level of your fish!"},
		"upgrade_name": {"fr": "Poisson", "en": "Fish"},
		"icons": [fish["model"] for fish in FISHES],
		"upgrades": look_upgrades(FISHES, price_step=100),
	},
}
""" Upgrades sold by this mode's shop, collected by the modes registry. """

