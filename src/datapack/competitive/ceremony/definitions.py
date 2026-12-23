""" Every tick and every height of the thaw, the ceremony that ends a session, read by its stage, cameras, sounds and screen effect. """
# Imports
from dataclasses import dataclass, replace

from ..definitions import PALACE_Z, PODIUM_Z

# Constants
ORIGIN: tuple[float, float, float] = (0.5, 105, PODIUM_Z)
""" Middle of the top of the winners' step on the podium of the map, whose board stands behind it, in the north. """
STEP_BLOCKS: tuple[int, int] = (PALACE_Z - 33, PALACE_Z - 31)
""" First and last blocks of a step along the z axis. """

COLUMNS: tuple[tuple[int, int], ...] = ((0, 0), (-4, -1), (4, -2))
""" Offsets x and y of the three steps, 3 blocks wide, the winners' first. A column of ice rises from each. """

SEAT_TICK: int = 14
REVEAL_TICK: int = 24
OPENING_END: int = 104
""" The viewers reach the first camera behind a black screen at the first of these ticks, and the first column leaves at the last. """

FADE_TICKS: int = 20
RAMP: int = 12
""" Ticks a column takes to reach its full speed, then to brake. """

CUT_TICKS: int = 4
""" The screen is black at the start of each act, and dark for this long around it. """

CRACK_DELAYS: tuple[int, ...] = (6, 12, 17)
""" Ticks from the stop of a column to each creak of its ice. """

PARTY_DELAY: int = 80
""" Ticks from the burst of the winners at which the camera cuts to the crowd, on a beat of the fanfare. """

DANCE_TICKS: int = 5
""" Between two moves of the players who dance, crouching and standing up. """


# Classes
@dataclass(frozen=True, kw_only=True)
class Act:
	""" The reveal of one group: the columns still climbing rise together, its own one stops, and its ice breaks. """
	row: int
	""" Row of the group in the ranking, 0 for the winners. """
	start: int
	climb: int
	""" Ticks the columns climb. """
	base: int
	height: int
	""" Blocks above their step from which the columns leave, and at which they stop. """
	crack: int
	""" Ticks between the stop and the burst of the ice. """
	show: int
	""" Ticks the group is shown after that. """

	@property
	def stop(self) -> int:
		return self.start + self.climb

	@property
	def burst(self) -> int:
		return self.stop + self.crack

	@property
	def end(self) -> int:
		return self.burst + self.show

	@property
	def push(self) -> int:
		""" 1/100000 of a block per tick that the columns gain at each tick of their first RAMP ones. """
		return round(100000 * (self.height - self.base) / (RAMP * (self.climb - RAMP)))

	def lifted(self, tick: int) -> float:
		""" Blocks above their step at which the columns are.

		>>> act = Act(row=2, start=100, climb=72, base=0, height=7, crack=20, show=70)
		>>> act.lifted(100), round(act.lifted(136), 1), round(act.lifted(172), 1)
		(0.0, 3.6, 7.0)
		"""
		speed, climbed = 0, 0
		for left in range(self.climb - 1, self.climb - 1 - min(max(tick - self.start, 0), self.climb), -1):
			speed += self.push * ((left >= self.climb - RAMP) - (left < RAMP))
			climbed += speed
		return self.base + climbed / 100000


@dataclass(frozen=True)
class Show:
	""" The ceremony for a number of groups on the podium, 1 to 3. """
	acts: tuple[Act, ...]
	""" The third group first. """

	@property
	def fade(self) -> int:
		return self.acts[-1].end

	@property
	def end(self) -> int:
		return self.fade + FADE_TICKS

	def lifted(self, tick: int) -> float:
		""" Blocks above their step of the columns still climbing. """
		return next((act.lifted(tick) for act in self.acts if tick < act.end), float(self.acts[-1].height))


FULL_ACTS: tuple[Act, ...] = (
	Act(row=2, start=OPENING_END, climb=76, base=0, height=7, crack=22, show=72),
	Act(row=1, start=OPENING_END, climb=72, base=0, height=14, crack=24, show=78),
	Act(row=0, start=OPENING_END, climb=112, base=0, height=26, crack=44, show=190),
)
""" Each act as if it opened the ceremony. """


# Functions
def make_show(groups: int) -> Show:
	""" The acts of the groups there are, one after the other. """
	acts: list[Act] = []
	for act in FULL_ACTS:
		if act.row < groups:
			acts.append(replace(act, start=acts[-1].end, base=acts[-1].height) if acts else act)
	return Show(acts=tuple(acts))


SHOWS: dict[int, Show] = {groups: make_show(groups) for groups in (1, 2, 3)}

