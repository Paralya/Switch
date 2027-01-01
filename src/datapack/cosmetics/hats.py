""" Hats of the cosmetics shop: items worn on the head, put back every second on a free head, and kept off where a helmet or invisibility matters. """
# Imports
import stouputils as stp
from stewbeet import Item, JsonDict, Mem, write_function

# Constants
HATS: list[JsonDict] = [
	{"id": "none",           "name": {"fr": "Aucun",                "en": "None"},           "price":   0, "icon": "minecraft:barrier"},
	{"id": "horns",          "name": {"fr": "Cornes",               "en": "Horns"},          "price": 250, "credit": "Stoupy",     "icon": "horns"},
	{"id": "small_horns",    "name": {"fr": "Petites cornes",       "en": "Small Horns"},    "price": 250, "credit": "Stoupy",     "icon": "small_horns"},
	{"id": "sombrero",       "name": {"fr": "Sombrero",             "en": "Sombrero"},       "price": 250, "credit": "Fhara",      "icon": "sombrero"},
	{"id": "toque",          "name": {"fr": "Toque",                "en": "Chef's Hat"},     "price": 250, "credit": "Tata_Mymy",  "icon": "toque"},
	{"id": "visiere",        "name": {"fr": "Visière",              "en": "Visor"},          "price": 250, "credit": "Fhara",      "icon": "visiere"},
	{"id": "mask_re2",       "name": {"fr": "Masque RE2",           "en": "RE2 Mask"},       "price": 250, "credit": "Akwaden",    "icon": "mask_re2"},
	{"id": "abyssion_crown", "name": {"fr": "Couronne d'Abyssion",  "en": "Abyssion Crown"}, "price": 500, "credit": "Kokodricau", "icon": "abyssion_crown"},
	{"id": "rat",            "name": {"fr": "Rat gris",             "en": "Grey Rat"},       "price": 250, "credit": "Stoupy",     "icon": "rat"},
	{"id": "rat_chef",       "name": {"fr": "Rat cuisinier",        "en": "Chef Rat"},       "price": 500, "credit": "Stoupy",     "icon": "rat_chef"},
]
""" Hat choices, the first one free and wearing nothing. Models and textures come from Survisland, in assets/models/hats and assets/textures/hats. """

HATLESS_MODES: tuple[str, ...] = (
	"_coupdetat", "beat_the_kings", "capture_the_flag", "castagne", "laser_game", "layers_2_teams", "layers_4_teams", "pillars_of_fortune",
	"protect_the_king", "rush_the_flag", "rush_the_point", "traitors_game",
	"cigogne", "one_shot", "spectres_game",
	"minigolf",
	"call_of_duty",
)
""" Modes where a player wears a helmet, the ones that make players invisible, the one whose players ride a ball, then the shooter where a head is a target:
a hat there would block the helmet, hide a team, give a player away or look silly. """


# Functions
def setup_hat_items() -> None:
	""" Add every hat to the definitions, cursed so it can be neither taken off nor dropped. """
	ns: str = Mem.ctx.project_id
	models: str = f"{Mem.ctx.directory}/assets/models/hats"
	for hat in HATS[1:]:
		if hat["id"] == "small_horns":
			model: JsonDict = {"parent": f"{ns}:item/horns", "textures": dict.fromkeys(("0", "particle"), f"{ns}:item/horns"), "display": {"head": {"translation": [0, 10, -4], "scale": [0.75, 0.75, 0.75]}}}
		else:
			model = stp.json_load(f"{models}/{hat['id']}.json")
			model["textures"] = dict.fromkeys(model["textures"], f"{ns}:item/{hat['id']}")
		components: JsonDict = {
			"item_name": hat["name"]["en"],
			"max_stack_size": 1,
			"equippable": {"slot": "head"},
			"enchantments": {"binding_curse": 1, "vanishing_curse": 1},
			"enchantment_glint_override": False,
			"custom_data": {ns: {"hat": True}},
		}
		if "credit" in hat:
			components["lore"] = [{"text": f"Made by {hat['credit']}", "color": "gold", "italic": False}]
		Item(id=hat["id"], components=components, override_model=model)


def write_hats() -> None:
	""" Write the per-second hat loop and the wearing of the hat chosen in the shop. """
	ns: str = Mem.ctx.project_id
	worn: str = f"{ns}.cosmetics.hat"
	hat: str = f"*[custom_data~{{{ns}:{{hat:true}}}}]"
	hidden: str = "\n".join(f'execute if data storage {ns}:main {{current_game:"{mode}"}} run return 1' for mode in HATLESS_MODES)
	write_function(f"{ns}:cosmetics/hats/hidden", f"{hidden}\nreturn fail")
	write_function(f"{ns}:cosmetics/hats/take_off", f"execute as @a if items entity @s armor.head {hat} run item replace entity @s armor.head with air")
	write_function(f"{ns}:cosmetics/hats/second", f"""
execute if score #engine_state {ns}.data matches 3 if function {ns}:cosmetics/hats/hidden run return run function {ns}:cosmetics/hats/take_off

# A head holding anything but a hat, such as a mode's helmet, keeps it. Without a language, a player is still in the welcome, unseen
execute as @a[gamemode=!spectator,scores={{{ns}.lang=0..}}] unless items entity @s armor.head *[!custom_data~{{{ns}:{{hat:true}}}}] run function {ns}:cosmetics/hats/wear
""")
	wear: str = "\n".join(f"execute if score @s {worn} matches {k} run loot replace entity @s armor.head loot {ns}:i/{choice['id']}" for k, choice in enumerate(HATS) if k)
	write_function(f"{ns}:cosmetics/hats/wear", f"""
execute unless score @s {worn} matches 1.. if items entity @s armor.head * run return run item replace entity @s armor.head with air
{wear}
""")

	# The hat is back within the tick, so nobody sees it blink. Sparing it instead would keep the copies a creative player can make
	write_function(f"{ns}:cosmetics/hats/clear_inventory", f"""
clear @s
execute if entity @s[gamemode=!spectator] run function {ns}:cosmetics/hats/wear
""")

