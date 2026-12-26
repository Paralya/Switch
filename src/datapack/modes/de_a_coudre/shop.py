""" Dé à Coudre shop: the colour and the shape of the firework a player launches on scoring, in this mode, Simultaneous Jump and MLG à Coudre.

The perfect dé keeps a firework of its own on top of the player's (see modes/_common/firework), so it always outshines a plain point.
"""
# Imports
from stouputils import JsonDict

from ..fireworks import FIREWORK_COLORS, FIREWORK_SHAPES

# Constants
SHOP: JsonDict = {
	"firework_color": {"upgrade_name": {"fr": "Couleur du feu d'artifice", "en": "Firework colour"}, "choices": FIREWORK_COLORS},
	"firework_shape": {
		"ok_messages": {"fr": "Votre feu d'artifice a une nouvelle forme !", "en": "Your firework has a new shape!"},
		"error_messages": {"fr": "Vous n'avez pas assez d'argent pour changer la forme de votre feu d'artifice !", "en": "You don't have enough money to change your firework's shape!"},
		"downgrade_message": {"fr": "Vous avez vendu une forme de feu d'artifice !", "en": "You have sold a firework shape!"},
		"upgrade_name": {"fr": "Forme du feu d'artifice", "en": "Firework shape"},
		"icons": [level["icon"] for level in FIREWORK_SHAPES],
		"upgrades": [{"price": level["price"], "hover_text": level["hover_text"]} for level in FIREWORK_SHAPES[1:]],
	},
}
""" Upgrades sold by this mode's shop, collected by the modes registry. """

