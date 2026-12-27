""" Functions that find in a few tests, without a macro, the one thing a player has to run now. """
# Imports
from collections.abc import Callable, Iterable, Sequence
from itertools import batched
from math import ceil

from stewbeet import write_function

# Constants
BRANCHES: int = 6
""" Tests in each function of a search. """


# Functions
def write_moments(path: str, score: str, origin: int, events: Iterable[tuple[int, str]]) -> None:
	""" Write `<path>`, which runs the commands of the tick a score has reached.

	Args:
		score:  Holder and objective, such as `@s switch.welcome`.
		origin: Score at tick 0.
	"""
	moments: dict[int, list[str]] = {}
	for tick, commands in events:
		moments.setdefault(origin + tick, []).append(commands.strip())
	for reached, commands in moments.items():
		write_function(f"{path}/{reached}", "\n".join(commands))
	write_search(path, sorted(moments), lambda first, last: f"if score {score} matches {first}..{last}")


def write_search(path: str, keys: Sequence[int], condition: Callable[[int, int], str]) -> None:
	""" Write `<path>`, which runs `<path>/<key>` for the key that fits the player.

	Args:
		condition: Condition of `execute` that holds between two keys, both included.
	"""
	searches: list[tuple[str, Sequence[int]]] = [(path, keys)]
	for search, left in searches:
		for part in batched(left, ceil(len(left) / BRANCHES), strict=False):
			is_found: bool = len(part) == 1
			target: str = f"{path}/{part[0] if is_found else f'{part[0]}_{part[-1]}'}"
			write_function(search, f"execute {condition(part[0], part[-1])} run return run function {target}")
			if not is_found:
				searches.append((target, part))

