""" Which minigame each advancement belongs to, derived from where the datapack grants it.

Nothing declares the link.
An advancement belongs to every mode whose own functions grant it, or call a function of modes/_common that does, so moving a grant from one mode to another moves the advancement with it, with nothing to update.
"""
# Imports
import re

from stewbeet import Mem, write_function

from ..modes.catalogue import MODES
from .shared_memory import ALL_ADVANCEMENTS, LOAD_FILE, get_id

# Constants
GRANT_PATTERN: re.Pattern[str] = re.compile(r"advancement grant [^\n]*? only [a-z0-9_]+:visible/([a-z0-9_/]+)")
""" Captures the granted advancement, ex: "59" in `advancement grant @s only switch:visible/59`. """

MODE_FUNCTION: re.Pattern[str] = re.compile(r"^[a-z0-9_]+:modes/([a-z0-9_]+)/")
""" Captures the mode owning a generated function, ex: "pitchout" in "switch:modes/pitchout/tick". """

SHARED_CALL: re.Pattern[str] = re.compile(r"\bfunction ([a-z0-9_]+:modes/_common/[a-z0-9_/]+)")
""" Captures a function several modes share, ex: "switch:modes/_common/flag/score_fireworks". """

LOBBY_ADVANCEMENTS: tuple[str, ...] = ("83", "105")
""" Advancements of the lobby besides the jumps, the easter eggs hunt and the talk with an NPC. """


# Functions
def granted_by_mode() -> dict[str, list[str]]:
	""" Advancement ids each playable minigame grants, in the order of the advancement list.

	An advancement several modes grant is listed under each of them, which is what a player sees:
	it really is obtainable in each. Modes missing from the vote are skipped, nobody can play them.

	Returns:
		dict[str, list[str]]: Mode id -> advancement ids it grants
	"""
	order: dict[str, int] = {str(adv["id"]): rank for rank, adv in enumerate(ALL_ADVANCEMENTS)}
	playable: frozenset[str] = frozenset(mode.id for mode in MODES)

	granted: dict[str, set[str]] = {}
	functions = Mem.ctx.data.functions
	for path, function in functions.items():
		owner: re.Match[str] | None = MODE_FUNCTION.match(path)
		if owner is not None and owner.group(1) in playable:
			shared: list[str] = [functions[name].text for name in SHARED_CALL.findall(function.text) if name in functions]
			granted.setdefault(owner.group(1), set()).update(GRANT_PATTERN.findall("\n".join((function.text, *shared))))

	return {mode: sorted(ids, key=lambda id: order.get(id, len(order)))
		for mode, ids in sorted(granted.items()) if ids}


def write_by_mode_index() -> None:
	""" Append the mode -> advancements index and the menu categories to the advancements load file.

	A minigame's list fills the opening view of /trigger succes, which shows one page of 25 lines.
	"""
	ns: str = Mem.ctx.project_id
	by_mode: dict[str, list[str]] = granted_by_mode()
	assert all(len(ids) <= 25 for ids in by_mode.values()), "A minigame grants more advancements than the opening page of /trigger succes shows"

	in_a_mode: set[str] = {id for ids in by_mode.values() for id in ids}
	lobby: list[str] = [str(adv["id"]) for adv in ALL_ADVANCEMENTS if adv["category"] == "jump" or adv["id"] in LOBBY_ADVANCEMENTS]
	categories: dict[str, list[str]] = {
		"minigames": [str(adv["id"]) for adv in ALL_ADVANCEMENTS if adv["id"] in in_a_mode],
		"lobby": lobby,
		"general": [str(adv["id"]) for adv in ALL_ADVANCEMENTS if adv["id"] not in in_a_mode and adv["id"] not in lobby],
	}

	def snbt(lists: dict[str, list[str]]) -> str:
		return ", ".join(f"{name}:[{','.join(f'{{id:{get_id(id)}}}' for id in ids)}]" for name, ids in lists.items())
	write_function(f"{ns}:{LOAD_FILE}", f"""
# Advancements of each minigame and of each category, read by switch:player/trigger/succes/entry
data modify storage {ns}:advancements by_mode set value {{{snbt(by_mode)}}}
data modify storage {ns}:advancements categories set value {{{snbt(categories)}}}
""")

