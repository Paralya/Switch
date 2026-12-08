""" Cosmetics shop of the whole server, shown as the Switch shop: hats, and the firework a winner launches at the end of a game. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..modes.de_a_coudre.shop import FIREWORK_COLORS, FIREWORK_SHAPES
from ..modes.emit import firework_style
from .hats import HATS, write_hats

# Constants
SHOP: JsonDict = {
	"hat": {"upgrade_name": {"fr": "Chapeau", "en": "Hat"}, "choices": HATS, "preview": 64},
	"victory_color": {"upgrade_name": {"fr": "Couleur du feu d'artifice de victoire", "en": "Victory firework colour"}, "choices": FIREWORK_COLORS},
	"victory_shape": {
		"ok_messages": {"fr": "Votre feu d'artifice de victoire a une nouvelle forme !", "en": "Your victory firework has a new shape!"},
		"error_messages": {"fr": "Vous n'avez pas assez d'argent pour changer la forme de votre feu d'artifice de victoire !", "en": "You don't have enough money to change your victory firework's shape!"},
		"downgrade_message": {"fr": "Vous avez vendu une forme de feu d'artifice de victoire !", "en": "You have sold a victory firework shape!"},
		"upgrade_name": {"fr": "Forme du feu d'artifice de victoire", "en": "Victory firework shape"},
		"icons": [level["icon"] for level in FIREWORK_SHAPES],
		"upgrades": [{"price": level["price"], "hover_text": level["hover_text"]} for level in FIREWORK_SHAPES[1:]],
	},
}
""" Upgrades of the cosmetics shop, the shop engine reading it like a mode's. """


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	write_hats()

	# Three rockets climbing one after the other over each winner
	write_function(f"{ns}:cosmetics/victory", f"""
data modify storage {ns}:temp firework set value {{life:20,shape:"burst",colors:[I;255],fade:[I;]}}
{firework_style(f"{ns}.cosmetics.victory")}
function {ns}:modes/_common/firework_summon with storage {ns}:temp firework
data modify storage {ns}:temp firework.life set value 30
function {ns}:modes/_common/firework_summon with storage {ns}:temp firework
data modify storage {ns}:temp firework.life set value 40
function {ns}:modes/_common/firework_summon with storage {ns}:temp firework
""")

