""" Race shop: one look per vehicle, each a choice of its own, so a new vehicle (horses) is one more entry. """
# Imports
from stouputils import JsonDict

# Constants
SHEEP_COLORS: list[tuple[str, str, str]] = [
	("orange", "orange", "Orange"), ("magenta", "magenta", "Magenta"), ("light_blue", "bleu ciel", "Light Blue"),
	("yellow", "jaune", "Yellow"), ("lime", "vert citron", "Lime"), ("pink", "rose", "Pink"), ("gray", "gris", "Gray"),
	("light_gray", "gris clair", "Light Gray"), ("cyan", "cyan", "Cyan"), ("purple", "violet", "Purple"),
	("blue", "bleu", "Blue"), ("brown", "marron", "Brown"), ("green", "vert", "Green"), ("red", "rouge", "Red"), ("black", "noir", "Black"),
]
""" Sheep wool colours in vanilla order from orange, ShoppingKart models 26 to 40. """

CAT_VARIANTS: list[tuple[str, str, str]] = [
	("white", "Chat blanc", "White Cat"), ("black", "Chat noir", "Black Cat"), ("red", "Chat roux", "Red Cat"),
	("siamese", "Chat siamois", "Siamese Cat"), ("british_shorthair", "British Shorthair", "British Shorthair"),
	("calico", "Chat calico", "Calico Cat"), ("persian", "Chat persan", "Persian Cat"), ("ragdoll", "Ragdoll", "Ragdoll"),
	("tabby", "Chat tigré", "Tabby Cat"), ("all_black", "Chat tout noir", "All Black Cat"), ("jellie", "Jellie", "Jellie"),
]
""" Cat variants, ShoppingKart models 3 to 13. """

KARTS: list[JsonDict] = [
	{"id": "caddie", "name": {"fr": "Caddie", "en": "Shopping Cart"}, "price": 0, "model": 0, "icon": "minecraft:minecart"},
	{"id": "small_caddie", "name": {"fr": "Petit caddie", "en": "Small Shopping Cart"}, "price": 0, "model": 1, "icon": "minecraft:minecart"},
	{"id": "pig", "name": {"fr": "Cochon", "en": "Pig"}, "price": 0, "model": 23, "icon": "minecraft:pig_spawn_egg"},
	{"id": "cow", "name": {"fr": "Vache", "en": "Cow"}, "price": 0, "model": 42, "icon": "minecraft:cow_spawn_egg"},
	{"id": "white_sheep", "name": {"fr": "Mouton blanc", "en": "White Sheep"}, "price": 0, "model": 25, "icon": "minecraft:white_wool"},
	{"id": "saddled_pig", "name": {"fr": "Cochon sellé", "en": "Saddled Pig"}, "price": 100, "model": 22, "icon": "minecraft:saddle"},
	{"id": "sheared_sheep", "name": {"fr": "Mouton tondu", "en": "Sheared Sheep"}, "price": 100, "model": 24, "icon": "minecraft:sheep_spawn_egg"},
	*[{"id": f"{color}_sheep", "name": {"fr": f"Mouton {fr}", "en": f"{en} Sheep"}, "price": 100, "model": 26 + i, "icon": f"minecraft:{color}_wool"}
		for i, (color, fr, en) in enumerate(SHEEP_COLORS)],
	*[{"id": f"{variant}_cat", "name": {"fr": fr, "en": en}, "price": 100, "model": 3 + i, "icon": "minecraft:cat_spawn_egg"}
		for i, (variant, fr, en) in enumerate(CAT_VARIANTS)],
	{"id": "goat", "name": {"fr": "Chèvre", "en": "Goat"}, "price": 100, "model": 18, "icon": "minecraft:goat_spawn_egg"},
	{"id": "left_horned_goat", "name": {"fr": "Chèvre à corne gauche", "en": "Left Horned Goat"}, "price": 100, "model": 19, "icon": "minecraft:goat_horn"},
	{"id": "right_horned_goat", "name": {"fr": "Chèvre à corne droite", "en": "Right Horned Goat"}, "price": 100, "model": 20, "icon": "minecraft:goat_horn"},
	{"id": "hornless_goat", "name": {"fr": "Chèvre sans cornes", "en": "Hornless Goat"}, "price": 100, "model": 21, "icon": "minecraft:goat_spawn_egg"},
	{"id": "wolf", "name": {"fr": "Loup", "en": "Wolf"}, "price": 250, "model": 2, "icon": "minecraft:wolf_spawn_egg"},
	{"id": "ocelot", "name": {"fr": "Ocelot", "en": "Ocelot"}, "price": 250, "model": 14, "icon": "minecraft:ocelot_spawn_egg"},
	{"id": "fox", "name": {"fr": "Renard", "en": "Fox"}, "price": 250, "model": 15, "icon": "minecraft:fox_spawn_egg"},
	{"id": "snow_fox", "name": {"fr": "Renard des neiges", "en": "Snow Fox"}, "price": 250, "model": 16, "icon": "minecraft:sweet_berries"},
	{"id": "red_mooshroom", "name": {"fr": "Champimeuh rouge", "en": "Red Mooshroom"}, "price": 250, "model": 43, "icon": "minecraft:red_mushroom"},
	{"id": "brown_mooshroom", "name": {"fr": "Champimeuh brune", "en": "Brown Mooshroom"}, "price": 250, "model": 44, "icon": "minecraft:brown_mushroom"},
	{"id": "panda", "name": {"fr": "Panda", "en": "Panda"}, "price": 250, "model": 45, "icon": "minecraft:bamboo"},
	{"id": "armadillo", "name": {"fr": "Tatou", "en": "Armadillo"}, "price": 250, "model": 53, "icon": "minecraft:armadillo_scute"},
	{"id": "jeb_sheep", "name": {"fr": "Mouton jeb_", "en": "jeb_ Sheep"}, "price": 500, "model": 41, "icon": "minecraft:name_tag"},
	{"id": "sniffer", "name": {"fr": "Renifleur", "en": "Sniffer"}, "price": 500, "model": 51, "icon": "minecraft:sniffer_spawn_egg"},
	{"id": "baby_sniffer", "name": {"fr": "Bébé renifleur", "en": "Baby Sniffer"}, "price": 500, "model": 52, "icon": "minecraft:sniffer_egg"},
	{"id": "strider", "name": {"fr": "Arpenteur", "en": "Strider"}, "price": 500, "model": 54, "icon": "minecraft:strider_spawn_egg"},
	{"id": "turtle", "name": {"fr": "Tortue", "en": "Turtle"}, "price": 500, "model": 55, "icon": "minecraft:turtle_egg"},
]
""" Kart looks, by ShoppingKart model number, priced by rarity. The chicken and the axolotls stay out: their small size would change the collisions. """

BOATS: list[JsonDict] = [
	{"id": "bamboo", "name": {"fr": "Radeau en bambou", "en": "Bamboo Raft"}, "price": 0, "entity": "bamboo_chest_raft", "icon": "minecraft:bamboo_chest_raft"},
	{"id": "oak", "name": {"fr": "Bateau en chêne", "en": "Oak Boat"}, "price": 100, "entity": "oak_chest_boat", "icon": "minecraft:oak_chest_boat"},
	{"id": "spruce", "name": {"fr": "Bateau en sapin", "en": "Spruce Boat"}, "price": 100, "entity": "spruce_chest_boat", "icon": "minecraft:spruce_chest_boat"},
	{"id": "birch", "name": {"fr": "Bateau en bouleau", "en": "Birch Boat"}, "price": 100, "entity": "birch_chest_boat", "icon": "minecraft:birch_chest_boat"},
	{"id": "jungle", "name": {"fr": "Bateau en acajou", "en": "Jungle Boat"}, "price": 100, "entity": "jungle_chest_boat", "icon": "minecraft:jungle_chest_boat"},
	{"id": "acacia", "name": {"fr": "Bateau en acacia", "en": "Acacia Boat"}, "price": 100, "entity": "acacia_chest_boat", "icon": "minecraft:acacia_chest_boat"},
	{"id": "dark_oak", "name": {"fr": "Bateau en chêne noir", "en": "Dark Oak Boat"}, "price": 100, "entity": "dark_oak_chest_boat", "icon": "minecraft:dark_oak_chest_boat"},
	{"id": "mangrove", "name": {"fr": "Bateau en palétuvier", "en": "Mangrove Boat"}, "price": 250, "entity": "mangrove_chest_boat", "icon": "minecraft:mangrove_chest_boat"},
	{"id": "cherry", "name": {"fr": "Bateau en cerisier", "en": "Cherry Boat"}, "price": 250, "entity": "cherry_chest_boat", "icon": "minecraft:cherry_chest_boat"},
	{"id": "pale_oak", "name": {"fr": "Bateau en chêne pâle", "en": "Pale Oak Boat"}, "price": 500, "entity": "pale_oak_chest_boat", "icon": "minecraft:pale_oak_chest_boat"},
]
""" Boat looks for Race's boat maps. Chest boats seat a single player, like the raft the mode always summoned. """

SHOP: JsonDict = {
	"kart": {"upgrade_name": {"fr": "Kart", "en": "Kart"}, "choices": KARTS},
	"boat": {"upgrade_name": {"fr": "Bateau", "en": "Boat"}, "choices": BOATS},
}
""" Upgrades sold by this mode's shop, collected by the modes registry. """

