""" Build-time validation of the project's declarative data.

Catches at build time what used to only show up in game: a mode without its folder, a group that nobody declares, a map id with a typo.
Every message names the offending declaration and, when it can, the closest valid value.
"""
# Imports
import json
import re
from dataclasses import dataclass
from difflib import get_close_matches
from pathlib import Path

import stouputils as stp
from stewbeet import Mem

from .datapack.maps.generation.shared_memory import generated_maps
from .datapack.modes import NOT_GENERATED_MODES
from .datapack.modes.call_of_duty.maps import VIEWS as CALL_OF_DUTY_VIEWS
from .datapack.modes.catalogue import GROUPS, GROUPS_BY_ID, MODES
from .datapack.modes.definitions import grouped_modes

# Constants
MODES_FOLDER: Path = Path(__file__).parent / "datapack" / "modes"
""" Folder holding one package per minigame, used to check that every spec has its code. """

RESERVED_FOLDERS: frozenset[str] = frozenset({"_common", "_coupdetat"})
""" Mode folders that are helpers for the engine, never minigames of their own. """

MAPS_OUTSIDE_REGISTRY: frozenset[str] = frozenset({"build_battle", *CALL_OF_DUTY_VIEWS})
""" Maps whose mode places the players itself: those of the survival map pipeline are the only ones that maps/load can teleport to. """

CHOOSE_MAP_PATTERN: re.Pattern[str] = re.compile(r"choose_map_for\s*\{[^}]*maps:(\[[^\]]*\])")
""" Captures the maps list of a `function switch:maps/choose_map_for {id:"x", maps:[...]}` call. """

MAP_CONDITION_PATTERN: re.Pattern[str] = re.compile(r'\{map:"([a-z0-9_]+)"\}')
""" Captures the map id of a `if data storage switch:main {map:"x"}` condition. """

LEARNED_SLOT_WRITE: re.Pattern[str] = re.compile(r"item replace entity \S+ (hotbar\.\d|weapon\.offhand) with")
""" A raw write on a slot whose item a learned layout may have moved there. """

FIXED_LAYOUT_MODES: tuple[str, ...] = (
	"race", "build_battle", "gay_shooter", "murder_mystery", "thunder_spear", "rush_the_flag", "simultaneous_jump",
	"laser_game", "panic_chase", "mlg_a_coudre", "coin_chaser", "tnt_run", "warden_escape", "infected",
	"capture_the_flag/teleport_to_spawn", "rush_the_point/teleport_to_spawn",
)
""" Mode paths allowed to write learned slots by hand: modes without a learned kit, whose items are all alike or read back by slot, and the class menus that detect_chosen_class reads by slot. """


# Classes
@dataclass(frozen=True)
class Problem:
	""" One validation failure, rendered as a single actionable line. """

	message: str
	""" What is wrong, naming the offending declaration. """

	hint: str = ""
	""" Optional suggestion, ex: the closest valid map id. """

	def render(self) -> str:
		""" The message with its hint appended when there is one.

		Returns:
			str: The line to print

		>>> Problem("mode 'x' has no folder").render()
		"mode 'x' has no folder"
		>>> Problem("unknown map 'tnt_runn'", "did you mean 'tnt_run'?").render()
		"unknown map 'tnt_runn' (did you mean 'tnt_run'?)"
		"""
		return f"{self.message} ({self.hint})" if self.hint else self.message


class Validation:

	@staticmethod
	def suggest(value: str, candidates: list[str]) -> str:
		""" A "did you mean" hint for a value that was not found.

		Args:
			value:      The offending value, ex: "tnt_runn"
			candidates: Every valid value
		Returns:
			str: The hint, empty when nothing is close enough

		>>> Validation.suggest("tnt_runn", ["tnt_run", "spleef"])
		"did you mean 'tnt_run'?"
		>>> Validation.suggest("zzzzz", ["tnt_run"])
		''
		"""
		close: list[str] = get_close_matches(value, candidates, n=1)
		return f"did you mean '{close[0]}'?" if close else ""

	@staticmethod
	def declared_folders() -> set[str]:
		""" Mode folders holding a main.py, excluding the engine helpers.

		Returns:
			set[str]: Folder names, ex: {"tnt_run", "spleef"}
		"""
		return {entry.name for entry in MODES_FOLDER.iterdir()
			if entry.is_dir() and entry.name not in RESERVED_FOLDERS | NOT_GENERATED_MODES and (entry / "main.py").is_file()}

	@staticmethod
	def check_modes() -> list[Problem]:
		""" Every mode has a unique id, a folder, a sane player range and a declared group.

		Returns:
			list[Problem]: The failures found
		"""
		problems: list[Problem] = []
		folders: set[str] = Validation.declared_folders()
		seen: set[str] = set()

		for mode in MODES:
			if mode.id in seen:
				problems.append(Problem(f"mode '{mode.id}' is declared twice in MODES"))
			seen.add(mode.id)

			if mode.id not in folders:
				problems.append(Problem(
					f"mode '{mode.id}' has no folder src/datapack/modes/{mode.id}/main.py",
					Validation.suggest(mode.id, sorted(folders))))

			if mode.min_players < 1:
				problems.append(Problem(f"mode '{mode.id}' has min_players={mode.min_players}, expected 1 or more"))
			if mode.max_players is not None and mode.max_players < mode.min_players:
				problems.append(Problem(
					f"mode '{mode.id}' has max_players={mode.max_players} below min_players={mode.min_players}"))

		for group_id, modes in grouped_modes().items():
			if len(modes) > 1 and group_id not in GROUPS_BY_ID:
				problems.append(Problem(
					f"group '{group_id}' gathers {len(modes)} modes but is missing from GROUPS",
					Validation.suggest(group_id, sorted(GROUPS_BY_ID))))
		return problems

	@staticmethod
	def referenced_maps() -> dict[str, set[str]]:
		""" Every map id referenced by a generated function, mapped to the functions using it.

		Returns:
			dict[str, set[str]]: Map id -> function paths
		"""
		referenced: dict[str, set[str]] = {}
		for path, function in Mem.ctx.data.functions.items():
			text: str = function.text
			names: list[str] = MAP_CONDITION_PATTERN.findall(text)
			for raw in CHOOSE_MAP_PATTERN.findall(text):
				names.extend(json.loads(raw))
			for name in names:
				referenced.setdefault(name, set()).add(path)
		return referenced

	@staticmethod
	def check_maps() -> list[Problem]:
		""" Every referenced map is either generated or a known world map.

		Returns:
			list[Problem]: The failures found
		"""
		known: set[str] = set(generated_maps) | MAPS_OUTSIDE_REGISTRY
		problems: list[Problem] = []
		for name, paths in sorted(Validation.referenced_maps().items()):
			if name not in known:
				problems.append(Problem(
					f"unknown map '{name}' referenced by {sorted(paths)[0]}",
					Validation.suggest(name, sorted(generated_maps))))
		return problems

	@staticmethod
	def check_learned_slots() -> list[Problem]:
		""" No mode function but a kit give (the ones that load a learned layout) writes a learned slot by hand.

		Returns:
			list[Problem]: The failures found
		"""
		ns: str = Mem.ctx.project_id
		allowed: tuple[str, ...] = tuple(f"{ns}:modes/{mode}" for mode in FIXED_LAYOUT_MODES)
		return [
			Problem(f"{path} writes a learned slot by hand, over an item the player may have moved there", "give it through a KitItem, or by content")
			for path, function in Mem.ctx.data.functions.items()
			if path.startswith(f"{ns}:modes/") and not path.startswith(allowed)
			and f"{ns}.layout.kit" not in function.text and LEARNED_SLOT_WRITE.search(function.text)
		]

	@staticmethod
	def report_unvoted() -> None:
		""" Log the modes that generate but never reach the vote, and the groups nobody uses. """
		unvoted: list[str] = sorted(Validation.declared_folders() - {mode.id for mode in MODES})
		if unvoted:
			stp.info(f"{len(unvoted)} mode(s) generated but absent from the vote: {', '.join(unvoted)}")

		used: set[str] = {group_id for group_id, modes in grouped_modes().items() if len(modes) > 1}
		unused: list[str] = sorted(group.id for group in GROUPS if group.id not in used)
		if unused:
			stp.warning(f"{len(unused)} group(s) declared but unused: {', '.join(unused)}")

	@staticmethod
	def run() -> None:
		""" Run every check, then stop the build when something is wrong.

		Raises:
			ValueError: When at least one check failed
		"""
		problems: list[Problem] = Validation.check_modes() + Validation.check_maps() + Validation.check_learned_slots()
		Validation.report_unvoted()
		if problems:
			listed: str = "\n".join(f"  {problem.render()}" for problem in problems)
			raise ValueError(f"{len(problems)} declaration problem(s):\n{listed}")

