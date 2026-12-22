""" Stages, timings and places of the reveal, read by its rows, its projectiles and its cameras. """
# Imports
from dataclasses import dataclass

from ..definitions import BOARD_X, BOARD_Y, BOARD_Z
from ..vote import SLOTS


# Classes
@dataclass(frozen=True, kw_only=True)
class Stage:
	""" One kind of votes, thrown at the board as items: each one that lands moves the bar of its game. """
	fr: str
	en: str
	item: str
	""" The one its good has in the shop, a ballot for the votes. """
	size: float
	spin: int
	""" Degrees of yaw per tick. """
	unit: int
	""" Votes an item carries, before the crowd makes it carry more. """
	block: str
	""" Of a bar once it is hit. """
	color: str
	badge: str
	""" SNBT of what follows the number of a game it changes. """
	sound: str


@dataclass(frozen=True, kw_only=True)
class Rows:
	""" How the games spread over the board. """
	count: int
	height: float
	""" Of a row, in blocks. """
	first: float
	""" Height of the middle of the first row. """
	scale: float
	""" Of its texts. """

	@property
	def bar(self) -> float:
		return round(self.height * 0.84, 3)

	def middle(self, row: int) -> float:
		return self.first - row * self.height


# Constants
WHOLE: int = 1000000
""" As a unit: a single item carries everything. """

DELTA: str = '{score:{name:"#delta",objective:"NAMESPACE.competitive"}}'
STAGES: tuple[Stage, ...] = (
	Stage(
		fr="Les votes", en="The votes", item="paper", size=0.8, spin=28, unit=1,
		block="light_blue_concrete", color="#8FC7E8", badge='""', sound="block.note_block.bell",
	),
	Stage(
		fr="Les votes en plus", en="The extra votes", item="enchanted_book", size=1, spin=28, unit=1,
		block="lime_concrete", color="#8CF03C", badge=f'"+",{DELTA}', sound="block.note_block.chime",
	),
	Stage(
		fr="Les votes négatifs", en="The negative votes", item="poisonous_potato", size=1.2, spin=40, unit=2,
		block="red_concrete", color="#FF4D5E", badge=DELTA, sound="block.note_block.didgeridoo",
	),
	Stage(
		fr="Les votes doublés", en="The doubled votes", item="firework_rocket", size=2.4, spin=0, unit=WHOLE,
		block="orange_concrete", color="#FF9A3C", badge='"x2"', sound="entity.firework_rocket.large_blast",
	),
	Stage(
		fr="Les votes divisés par 2", en="The halved votes", item="shears", size=2.4, spin=0, unit=WHOLE,
		block="purple_concrete", color="#B56BFF", badge='"/2"', sound="entity.sheep.shear",
	),
)
""" In the order they apply. """

LAYOUTS: tuple[Rows, ...] = (
	Rows(count=5, height=1.56, first=112.55, scale=2.7),
	Rows(count=SLOTS, height=0.98, first=112.85, scale=1.8),
)
""" The first with room for every game is the one drawn. """

CENTER: float = (BOARD_X[0] + BOARD_X[1]) / 2
MIDDLE: float = (BOARD_Y[0] + BOARD_Y[1]) / 2
LEFT: float = BOARD_X[0] + 0.5
WIDTH: float = BOARD_X[1] - BOARD_X[0] - 1
FRONT: float = BOARD_Z + 0.3
""" In front of the bars, where the texts are and where the items land. """

SEAT_TICKS: int = 6
""" Between the summon of a camera and the first look through it. """
OPENING_TICKS: int = 50
""" Until the first item leaves, the time the camera takes to reach the board. """

FLIGHT_TICKS: int = 14
""" Of an item, from the feet of the crowd to the board. """
LONGEST_WAVES: int = 36
""" Launches of a stage at most: with more votes for one game, each item carries several. """

SETTLE_TICKS: int = 20
RANK_TICK: int = 12
""" Rest after the last hit of a stage, and how long before its end the rows take their new places. """

DRAW_DELAYS: tuple[int, ...] = (2, 2, 2, 3, 3, 4, 5, 7, 9, 13)
""" Ticks the light of a tie stays on each row, the last one being the winner. """

CUT_TICK: int = 14
WINNER_TICKS: int = 84
""" From the fall of the other games to the cut that shows the winner, then to the intro card. """

STAGES_TICKS: int = 380
CARD_TICKS: int = 160
""" The longest the stages can last, and the intro card: a camera must not let go before the next one, or before the game. """

