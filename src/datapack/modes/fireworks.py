""" Colours and shapes of the fireworks a player buys, shared by the Dé à Coudre shop and the cosmetics shop. """
# Imports
from stouputils import JsonDict

# Constants
FIREWORK_COLORS: list[JsonDict] = [
	{"id": "blue", "name": {"fr": "Bleu", "en": "Blue"}, "price": 0, "colors": [255], "icon": "minecraft:blue_dye"},
	{"id": "red", "name": {"fr": "Rouge", "en": "Red"}, "price": 100, "colors": [11743532], "icon": "minecraft:red_dye"},
	{"id": "orange", "name": {"fr": "Orange", "en": "Orange"}, "price": 100, "colors": [15435844], "icon": "minecraft:orange_dye"},
	{"id": "yellow", "name": {"fr": "Jaune", "en": "Yellow"}, "price": 100, "colors": [14602026], "icon": "minecraft:yellow_dye"},
	{"id": "lime", "name": {"fr": "Vert citron", "en": "Lime"}, "price": 100, "colors": [4312372], "icon": "minecraft:lime_dye"},
	{"id": "cyan", "name": {"fr": "Cyan", "en": "Cyan"}, "price": 100, "colors": [2651799], "icon": "minecraft:cyan_dye"},
	{"id": "light_blue", "name": {"fr": "Bleu ciel", "en": "Light blue"}, "price": 100, "colors": [6719955], "icon": "minecraft:light_blue_dye"},
	{"id": "purple", "name": {"fr": "Violet", "en": "Purple"}, "price": 100, "colors": [8073150], "icon": "minecraft:purple_dye"},
	{"id": "magenta", "name": {"fr": "Magenta", "en": "Magenta"}, "price": 100, "colors": [12801229], "icon": "minecraft:magenta_dye"},
	{"id": "pink", "name": {"fr": "Rose", "en": "Pink"}, "price": 100, "colors": [14188952], "icon": "minecraft:pink_dye"},
	{"id": "white", "name": {"fr": "Blanc", "en": "White"}, "price": 100, "colors": [15790320], "icon": "minecraft:white_dye"},
	{"id": "tricolour", "name": {"fr": "Tricolore", "en": "Tricolour"}, "price": 300, "colors": [2437522, 15790320, 11743532], "icon": "minecraft:firework_rocket"},
	{"id": "rainbow", "name": {"fr": "Arc-en-ciel", "en": "Rainbow"}, "price": 500, "colors": [11743532, 15435844, 14602026, 4312372, 6719955, 8073150], "icon": "minecraft:firework_star"},
]
""" Firework colours in vanilla dye values, the first one free. """

FIREWORK_SHAPES: list[JsonDict] = [
	{"shape": "burst", "icon": "minecraft:gunpowder"},
	{"shape": "small_ball", "icon": "minecraft:firework_star", "price": 100, "hover_text": {"fr": "Éclat -> Petite boule", "en": "Burst -> Small ball"}},
	{"shape": "star", "icon": "minecraft:nether_star", "price": 200, "hover_text": {"fr": "Petite boule -> Étoile", "en": "Small ball -> Star"}},
	{"shape": "creeper", "icon": "minecraft:creeper_head", "price": 300, "hover_text": {"fr": "Étoile -> Creeper", "en": "Star -> Creeper"}},
	{"shape": "star", "icon": "minecraft:glowstone_dust", "fade": [15790320], "price": 400, "hover_text": {"fr": "Creeper -> Étoile qui pâlit", "en": "Creeper -> Fading star"}},
]
""" Firework shapes by level, level 0 being free. The large ball stays the perfect dé's own. """

