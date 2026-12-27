""" Places of the heroes who share a ceremony: packed under the open roof of the kiosk, then side by side at the top of the climb. """
# Imports
from dataclasses import dataclass

from .definitions import LIFT_HEIGHT, LIFT_PUSH, LOOK_TOP

# Constants
MAX_HEROES: int = 8
""" Players sharing one ceremony. The others get the next one, right after. """

GROUPS: range = range(1, MAX_HEROES + 1)

APART_TICK: int = 26
""" Ticks into the climb after which the heroes, out of the kiosk, spread to both sides. """

OPENING: float = 1.8
""" Blocks from the middle of the open roof that a hero can stand at and still fly through it. """


# Classes
@dataclass(frozen=True)
class Place:
	""" Where one hero stands, in blocks from the spawn: `end_x` is the one at the top, where they all share the same z. """
	x: float
	z: float
	end_x: float

	def slope(self, start: float, end: float) -> float:
		""" Score of `#lift_speed` to blocks moved sideways in the same tick, for a move that lasts from APART_TICK to the end of the climb. """
		left_behind: float = APART_TICK * (APART_TICK + 1) / 2 * LIFT_PUSH / 100000
		return round((end - start) / (LIFT_HEIGHT - left_behind) / 100000, 10)


@dataclass(frozen=True)
class Formation:
	""" The row a number of heroes makes at the top of the climb. """
	heroes: int

	@property
	def spacing(self) -> float:
		return round(2.4 + 5 / self.heroes, 2)

	@property
	def half_width(self) -> float:
		return (self.heroes - 1) / 2 * self.spacing

	@property
	def badge_scale(self) -> float:
		return min(7.4, self.spacing)

	@property
	def places(self) -> list[Place]:
		""" From left to right as the last camera sees them, looking south. In a crowded kiosk, every other hero stands one step behind. """
		packed: float = min(1, OPENING / max(self.half_width, 0.1))
		ends: list[float] = [round(self.half_width - index * self.spacing, 2) for index in range(self.heroes)]
		return [
			Place(x=round(end * packed, 2), z=0 if self.heroes < 4 else (0.7 if index % 2 else -0.7), end_x=end)
			for index, end in enumerate(ends)
		]

	def nbt(self) -> str:
		""" What the stage reads of a formation: a list of places, in slot order, and the sizes that depend on the room each hero has. """
		alone: bool = self.heroes == 1
		scale: float = self.badge_scale
		share: float = self.heroes**-0.5
		shared: str = f"badge_height:{LOOK_TOP if alone else 3.9 + 0.22 * scale:.3f}d,shards:{260 * share:.0f},sparks:{160 * share:.0f}"
		places: str = ",".join(
			f"{{x:{place.x:g}d,z:{place.z:g}d,slope_x:{place.slope(place.x, place.end_x):.10f}d,slope_z:{place.slope(place.z, 0):.10f}d,{shared}}}"
			for place in self.places
		)
		sizes: dict[str, float] = {
			"badge": scale, "badge_overshoot": scale * 1.135,
			"gem": scale * 0.081, "gem_orbit": 4.4 if alone else self.spacing / 2,
			"relic": 0.5 * share**0.7, "relic_orbit": min(2.4, self.spacing * 0.45),
		}
		return f"{{places:[{places}],{','.join(f'{name}:{value:.3f}f' for name, value in sizes.items())}}}"

