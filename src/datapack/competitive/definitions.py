""" What a competitive session is made of: its settings, the games it can offer and the coordinates of its map. """
# Imports
from dataclasses import dataclass
from enum import IntEnum

from stouputils.typing import JsonDict

from ..maps.generation.global_files import map_pools
from ..modes.catalogue import MODES
from ..modes.definitions import mode_entry, variant_entry
from ..modes.spec import ModeSpec
from .scoring import NOT_IN_SESSIONS, RULE_OF_MODE
from .squads.definitions import MENTION, SQUAD_GAMES


# Classes
@dataclass(frozen=True, kw_only=True)
class Setting:
	""" A number the host picks in the settings dialog. """
	key: str
	label: dict[str, str]
	values: tuple[int, ...]
	""" From the lowest. """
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
	HISTORY = 25
	SHOP = 30
	BUY_POINT = 31
	BUY = 32
	""" From here to 36, plus the rank of the good. """
	CHOOSE_RECEIVER = 37
	SHOW_VOTES = 38
	OBJECTS = 39
	BOOST = 40
	""" From here to 49, plus the number of the game in the vote. """
	HALVE = 50
	""" From here to 59, likewise. """
	PLAY = 60
	""" From here to 69, plus the rank of the thing a group owns. """
	PROTECT = 70
	""" From here to 79, plus the number of the game in the vote. """
	ROB = 700
	""" From here to 749, plus the number of the group. """
	HEX = 750
	""" From here to 799, likewise. """
	COUP = 800
	""" From here to 999, plus the rank of the entry. """
	GIVE_TO = 500000
	""" From here to 599999, plus the {ns}.id of a player of the group that receives. """
	CURSE = 600000
	""" From here to 699999, plus the {ns}.id of the victim. """
	GIVE = 700000
	""" From here to 799999, plus 10 times the number of the group and the rank of the amount. """

	BARE = 1
	""" What /trigger sets without a value, which opens the shop. """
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
	FORCE_LAUNCH = 26
	LOWER_SETTING = 80
	""" From here to 89, plus the rank of the setting. """
	RAISE_SETTING = 90
	""" From here to 99, likewise. """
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

HOLD_TICKS: int = 6
""" A held button clicks every 4 ticks, which counts as one click until it is released this long. """

AUTO: int = -1
""" As the time the ranking is hidden: the last hour, or the last third of a session under three hours. """

SETTINGS: tuple[Setting, ...] = (
	Setting(key="duration", label={"fr": "Durée", "en": "Duration"}, values=(30, 45, 60, 90, 120, 150, 180, 210, 240, 300), default=180),
	Setting(key="hide", label={"fr": "Classement caché", "en": "Ranking hidden"}, values=(AUTO, 0, 10, 15, 20, 30, 45, 60, 90, 120), default=AUTO),
	Setting(key="vote", label={"fr": "Temps de vote", "en": "Voting time"}, values=(15, 20, 30, 45, 60), default=60),
	Setting(key="options", label={"fr": "Jeux proposés", "en": "Games offered"}, values=(2, 3, 4, 5, 6, 7), default=4),
	Setting(key="size", label={"fr": "Joueurs par groupe", "en": "Players per group"}, values=(1, 2, 3, 4, 5, 6), default=2),
)

OFF_BY_DEFAULT: tuple[str, ...] = ("traitors_game", "glassrunner", "infected", "panic_chase", "capture_the_flag", "build_battle", "fish_fight")
""" Games whose rules, length or maps suit a session badly, which the host can still switch on. """

BANNED_BY_DEFAULT: dict[str, tuple[str, ...]] = {"traitors_game": ("la_fromagerie",)}
""" Maps of each pool left out of a session, which the host can still put back. """

PALACE: str = "competitive_palace"
""" The map of a session, one of those of the games: its original is in the overworld, and the players are on its copy in {ns}:game. """
PALACE_Z: int = -2000
""" z of its middle, x being 0. """

ARRIVAL: str = f"0.5 101 {PALACE_Z + 11.5}"
""" Where a player reaches the map, looking north at the board. """
PODIUM: tuple[tuple[float, int], ...] = ((0.5, 105), (-3.5, 104), (4.5, 103))
""" (x, y) of the middle of the steps of the first, second and third groups. """
PODIUM_Z: float = PALACE_Z - 31.5
PODIUM_SPOTS: tuple[tuple[float, float], ...] = ((-0.6, 0), (0.6, 0), (0, 0.9), (-1.2, 0.9), (1.2, 0.9), (0, -0.9))
""" (x, z) from the middle of a step for each member of its group, the first two facing the crowd side by side. """
BOARD_X: tuple[float, float] = (-9.0, 10.0)
BOARD_Y: tuple[float, float] = (105.0, 116.0)
BOARD_Z: float = PALACE_Z - 35.9
""" Just in front of the board's blocks, whose face looks south. """


# Functions
def clock_text(minutes: int) -> str:
	"""
	>>> clock_text(45), clock_text(60), clock_text(150)
	('45min', '1h', '2h30')
	"""
	hours, left = divmod(minutes, 60)
	return f"{hours}h{left or ''}" if hours else f"{left}min"


def setting_text(setting: Setting, number: int, lang: str) -> str:
	""" How a value of a setting reads, except AUTO, which depends on another one. """
	match setting.key:
		case "duration":
			return clock_text(number)
		case "hide":
			return clock_text(number) if number else {"fr": "jamais", "en": "never"}[lang]
		case "vote":
			return f"{number}s"
		case "options":
			return f"{number} + 1 " + {"fr": "aléatoire", "en": "random"}[lang]
		case _:
			return str(number)


def map_label(name: str) -> str:
	"""
	>>> map_label("pitch_creep_1")
	'Pitch Creep 1'
	"""
	return name.replace("_", " ").title()


def session_entries() -> list[JsonDict]:
	""" Every game a session can offer, a mode with variants giving one entry per variant, with the map pool `<mode>_<variant>` if there is one or else those of the mode.

	An entry holds what the vote and the launch read from a "selections" entry, plus its key in the profiles, its point rule and its maps.
	"""
	pools: dict[str, dict[str, list[str]]] = map_pools()

	def entry(mode: ModeSpec, base: JsonDict, key: str, names: dict[str, str], pool_ids: list[str]) -> JsonDict:
		return {
			"key": key,
			**{field: base[field] for field in ("id", "variant", "name_fr", "lore_fr", "lore_en", "index") if field in base},
			**{f"display_name_{lang}": {"text": name, "color": "yellow"} for lang, name in names.items()},
			**({f"mention_{lang}": text for lang, text in MENTION.items()} if mode.id in SQUAD_GAMES else {}),
			"min_players": base["min_players"],
			"max_players": NO_LIMIT if base["max_players"] == -1 else base["max_players"],
			"rule": RULE_OF_MODE[mode.id],
			"maps": [{"pool": pool, "id": name, "label": map_label(name)} for pool in pool_ids for name in pools[mode.id][pool]],
		}

	entries: list[JsonDict] = []
	for index, mode in enumerate(MODES, start=1):
		if mode.id in NOT_IN_SESSIONS:
			continue
		names: dict[str, str] = {lang: mode.display_name(lang) for lang in ("fr", "en")}
		if not mode.variants:
			entries.append(entry(mode, mode_entry(mode, index), mode.id, names, list(pools[mode.id])))
			continue
		for variant in mode.variants:
			key: str = f"{mode.id}_{variant.id}"
			entries.append(entry(
				mode, variant_entry(mode, variant, index), key, {lang: f"{name} ({variant.display_name(lang)})" for lang, name in names.items()},
				[key] if key in pools[mode.id] else list(pools[mode.id]),
			))
	return entries

