""" What a competitive session is made of: its settings, the games it can offer and the coordinates of its map. """
# Imports
from dataclasses import dataclass
from enum import IntEnum

from stouputils.typing import JsonDict

from ..maps.generation.global_files import map_pools
from ..modes.catalogue import MODES
from ..modes.definitions import mode_entry, variant_entry
from ..modes.spec import ModeSpec
from .scoring import RULE_OF_MODE


# Classes
@dataclass(frozen=True, kw_only=True)
class Setting:
	""" A number the host picks in the settings dialog, one digit of the trigger value being its rank in `values`. """
	key: str
	label: dict[str, str]
	unit: dict[str, str]
	values: tuple[int, ...]
	""" Ten at most. """
	default: int


@dataclass(frozen=True, kw_only=True)
class GroupBanner:
	""" The name of a group and the banner it goes by. """
	color: str
	""" Dye of the banner. """
	fr: str
	en: str
	text: str
	""" Color of the name, light enough to read on a tooltip. """
	pattern: str = ""
	""" A pattern of src/resource_pack/banners.py, or a vanilla one with its namespace. """
	ink: str = ""
	""" Dye of the pattern. """

	def name(self, lang: str) -> str:
		return {"fr": self.fr, "en": self.en}[lang]


class Trigger(IntEnum):
	""" Values of {ns}.trigger.competitive, which every button of the session sets. The ones from BARE on are for the hosts only. """
	CLOSE_DIALOG = 5
	ACCEPT = 100000
	""" From here to 199999, plus the {ns}.id of the player asking to join. """
	REFUSE = 400000
	""" From here to 499999, likewise. """
	SHOP = 30
	BUY_POINT = 31
	BUY_DOUBLE = 32
	BUY_TRIPLE = 33
	CHOOSE_VICTIM = 34
	CHOOSE_BOOSTED = 35
	CHOOSE_HALVED = 36
	CHOOSE_RECEIVER = 37
	SHOW_VOTES = 38
	BOOST = 40
	""" From here to 49, plus the number of the game in the vote. """
	HALVE = 50
	""" From here to 59, likewise. """
	GIVE_TO = 500000
	""" From here to 599999, plus the {ns}.id of a player of the group that receives. """
	CURSE = 600000
	""" From here to 699999, plus the {ns}.id of the victim. """
	GIVE = 700000
	""" From here to 799999, plus 10 times the number of the group and the rank of the amount. """

	BARE = 1
	""" What /trigger sets without a value: the menu for a host, the shop for the others. """
	HOME = 10
	SETTINGS = 11
	GAMES = 12
	MAPS = 13
	PROFILES = 14
	PLAYERS = 15
	OPEN = 20
	LAUNCH = 21
	LAST_GAME = 22
	ASK_CLOSE = 23
	CLOSE = 24
	TOGGLE_GAME = 100
	""" From here to 199, plus the rank of the entry. """
	GAME_MAPS = 200
	""" From here to 299, plus the rank of the entry. """
	LOAD_PROFILE = 300
	""" From here to 399, plus the rank of the profile. """
	DELETE_PROFILE = 400
	""" From here to 499, plus the rank of the profile: asks for the confirmation. """
	OVERWRITE_PROFILE = 500
	""" From here to 599, plus the rank of the profile. """
	CONFIRM_DELETE = 600
	""" From here to 699, plus the rank of the profile. """
	TOGGLE_MAP = 1000
	""" From here to 89999, plus 1000 times the rank of the entry and the rank of the map. """
	SAVE_SETTINGS = 90000
	""" From here to 99999, whose last four digits are the rank of each value picked, in the order of SETTINGS. """
	REMOVE = 200000
	""" From here to 299999, plus the {ns}.id of the player. """
	ADD = 300000
	""" From here to 399999, plus the {ns}.id of the player. """


# Constants
GROUPS: tuple[GroupBanner, ...] = (
	GroupBanner(color="red", fr="Rouge", en="Red", text="#FF4D5E"),
	GroupBanner(color="blue", fr="Bleu", en="Blue", text="#5B8CFF"),
	GroupBanner(color="lime", fr="Vert clair", en="Lime", text="#8CF03C"),
	GroupBanner(color="yellow", fr="Jaune", en="Yellow", text="#FFE04A"),
	GroupBanner(color="orange", fr="Orange", en="Orange", text="#FF9A3C"),
	GroupBanner(color="purple", fr="Violet", en="Purple", text="#B56BFF"),
	GroupBanner(color="light_blue", fr="Bleu ciel", en="Light Blue", text="#7FD4FF"),
	GroupBanner(color="pink", fr="Rose", en="Pink", text="#FF9CC8"),
	GroupBanner(color="white", fr="Blanc", en="White", text="#FFFFFF"),
	GroupBanner(color="black", fr="Noir", en="Black", text="#8C8C9C"),
	GroupBanner(color="green", fr="Vert", en="Green", text="#5FB548"),
	GroupBanner(color="cyan", fr="Turquoise", en="Cyan", text="#2FC4C4"),
	GroupBanner(color="magenta", fr="Magenta", en="Magenta", text="#E667DD"),
	GroupBanner(color="brown", fr="Marron", en="Brown", text="#C08552"),
	GroupBanner(color="gray", fr="Gris", en="Gray", text="#9AA0A8"),
	GroupBanner(color="light_gray", fr="Gris clair", en="Light Gray", text="#C9CDD2"),
	GroupBanner(color="red", fr="Rouge étoile", en="Red Star", text="#FF4D5E", pattern="star", ink="yellow"),
	GroupBanner(color="blue", fr="Bleu flocon", en="Blue Snowflake", text="#5B8CFF", pattern="snowflake", ink="white"),
	GroupBanner(color="lime", fr="Vert creeper", en="Green Creeper", text="#8CF03C", pattern="minecraft:creeper", ink="black"),
	GroupBanner(color="yellow", fr="Jaune éclair", en="Yellow Bolt", text="#FFE04A", pattern="bolt", ink="black"),
	GroupBanner(color="orange", fr="Orange fleur", en="Orange Flower", text="#FF9A3C", pattern="minecraft:flower", ink="white"),
	GroupBanner(color="purple", fr="Violet lune", en="Purple Moon", text="#B56BFF", pattern="moon", ink="yellow"),
	GroupBanner(color="pink", fr="Rose cœur", en="Pink Heart", text="#FF9CC8", pattern="heart", ink="red"),
	GroupBanner(color="black", fr="Noir crâne", en="Black Skull", text="#8C8C9C", pattern="minecraft:skull", ink="white"),
)
""" In the order of their numbers, from 1. """

MAX_GROUPS: int = len(GROUPS)
""" The board has rows for 24. """

MAX_PROFILES: int = 99
""" The rank after the last one loads the default settings. """

NO_LIMIT: int = 2147483647

SETTINGS: tuple[Setting, ...] = (
	Setting(
		key="duration", label={"fr": "Durée", "en": "Duration"}, unit={"fr": " min", "en": " min"},
		values=(30, 45, 60, 90, 120, 150, 180, 210, 240, 300), default=180,
	),
	Setting(
		key="vote", label={"fr": "Temps de vote", "en": "Voting time"}, unit={"fr": " s", "en": " s"},
		values=(15, 20, 30, 45, 60), default=60,
	),
	Setting(
		key="options", label={"fr": "Jeux proposés", "en": "Games offered"}, unit={"fr": " + 1 aléatoire", "en": " + 1 random"},
		values=(2, 3, 4, 5, 6, 7), default=4,
	),
	Setting(
		key="size", label={"fr": "Joueurs par groupe", "en": "Players per group"}, unit={"fr": "", "en": ""},
		values=(1, 2, 3, 4, 5, 6), default=2,
	),
)

OFF_BY_DEFAULT: tuple[str, ...] = ("traitors_game", "glassrunner", "infected", "panic_chase", "capture_the_flag", "build_battle", "fish_fight")
""" Games whose rules, length or maps suit a session badly, which the host can still switch on. """

ARRIVAL: str = "0.5 101 11.5"
""" Where a player reaches the map, looking north at the board. """
PODIUM: tuple[tuple[float, int], ...] = ((0.5, 105), (-3.5, 104), (4.5, 103))
""" (x, y) of the middle of the steps of the first, second and third groups. """
PODIUM_Z: float = -31.5
PODIUM_SPOTS: tuple[tuple[float, float], ...] = ((-0.6, 0), (0.6, 0), (0, 0.9), (-1.2, 0.9), (1.2, 0.9), (0, -0.9))
""" (x, z) from the middle of a step for each member of its group, the first two facing the crowd side by side. """
BOARD_X: tuple[float, float] = (-9.0, 10.0)
BOARD_Y: tuple[float, float] = (105.0, 116.0)
BOARD_Z: float = -35.9
""" Just in front of the board's blocks, whose face looks south. """


# Functions
def map_label(name: str) -> str:
	"""
	>>> map_label("pitch_creep_1")
	'Pitch Creep 1'
	"""
	return name.replace("_", " ").title()


def session_entries() -> list[JsonDict]:
	""" Every game a session can offer, a mode with variants giving one entry per variant.

	An entry holds what the vote and the launch read from a "selections" entry, plus its key in the profiles, its point rule and its maps.
	"""
	pools: dict[str, dict[str, list[str]]] = map_pools()

	def entry(mode: ModeSpec, base: JsonDict, key: str, names: dict[str, str], pool_ids: list[str]) -> JsonDict:
		return {
			"key": key,
			**{field: base[field] for field in ("id", "variant", "name_fr", "lore_fr", "lore_en", "index") if field in base},
			**{f"display_name_{lang}": {"text": name, "color": "yellow"} for lang, name in names.items()},
			"min_players": mode.min_players,
			"max_players": NO_LIMIT if mode.max_players is None else mode.max_players,
			"rule": RULE_OF_MODE[mode.id],
			"maps": [{"pool": pool, "id": name, "label": map_label(name)} for pool in pool_ids for name in pools[mode.id][pool]],
		}

	entries: list[JsonDict] = []
	for index, mode in enumerate(MODES, start=1):
		names: dict[str, str] = {lang: mode.display_name(lang) for lang in ("fr", "en")}
		if not mode.variants:
			entries.append(entry(mode, mode_entry(mode, index), mode.id, names, list(pools[mode.id])))
			continue
		entries += [
			entry(
				mode, variant_entry(mode, variant, index), f"{mode.id}_{variant.id}",
				{lang: f"{name} ({variant.display_name(lang)})" for lang, name in names.items()}, [f"{mode.id}_{variant.id}"],
			)
			for variant in mode.variants
		]
	return entries

