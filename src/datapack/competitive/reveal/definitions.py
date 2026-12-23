""" Stages, timings and places of the reveal, read by its rows, its projectiles and its cameras. """
# Imports
from dataclasses import dataclass

from ..definitions import BOARD_X, BOARD_Y, BOARD_Z
from ..objects.definitions import THING
from ..vote import IMMUNE_LOSS, SLOTS


# Classes
@dataclass(frozen=True, kw_only=True)
class Stage:
	""" One kind of votes, thrown at the board as items: each one that lands moves the bar of its game. """
	key: str
	""" The one of the thing behind it, if it is a single one. """
	fr: str
	en: str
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
	falling: int = 0
	""" The bar loses one part out of this many, which falls, none by default. """

	def snbt(self) -> str:
		""" The item: the one of the thing, or a ballot, which shines when it was bought. """
		if self.key in THING:
			return THING[self.key].snbt()
		glint: str = ',components:{"minecraft:enchantment_glint_override":true}' if self.key == "extra" else ""
		return f'{{id:"minecraft:paper"{glint}}}'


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
WHOLE: int = IMMUNE_LOSS
""" As a unit: a single item carries everything. """

DELTA: str = '{score:{name:"#delta",objective:"NAMESPACE.competitive"}}'
STAGES: tuple[Stage, ...] = (
	Stage(
		key="votes", fr="Les votes", en="The votes", size=0.8, spin=28, unit=1,
		block="light_blue_concrete", color="#8FC7E8", badge='""', sound="block.note_block.bell",
	),
	Stage(
		key="extra", fr="Les votes en plus", en="The extra votes", size=0.9, spin=28, unit=1,
		block="lime_concrete", color="#8CF03C", badge=f'"+",{DELTA}', sound="block.note_block.chime",
	),
	Stage(
		key="curse", fr="Les votes négatifs", en="The negative votes", size=1.2, spin=40, unit=2,
		block="red_concrete", color=THING["curse"].color, badge=DELTA, sound="block.note_block.didgeridoo",
	),
	Stage(
		key="boost", fr="Les votes doublés", en="The doubled votes", size=2.4, spin=0, unit=WHOLE,
		block="orange_concrete", color=THING["boost"].color, badge='"x2"', sound="entity.firework_rocket.large_blast",
	),
	Stage(
		key="halve", fr="Les votes divisés par 2", en="The halved votes", size=2.4, spin=0, unit=WHOLE,
		block="purple_concrete", color=THING["halve"].color, badge='"/2"', sound="entity.sheep.shear", falling=2,
	),
	Stage(
		key="immunity", fr="Collier d'immunité joué par ", en="Immunity necklace played by ", size=2.4, spin=0, unit=WHOLE,
		block="white_concrete", color=THING["immunity"].color, badge='""', sound="item.shield.break", falling=1,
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
FRONT: float = round(BOARD_Z + 0.3, 1)
""" In front of the bars, where the texts are and where the items land. """

FULL: int = 10000
""" A row, a full bar and an open row, for the scores of what moves. """

SEAT_TICKS: int = 6
""" Between the summon of a camera and the first look through it. """
OPENING_TICKS: int = 54
""" Until the first item leaves, the time the camera takes to reach the board. """

FLIGHT_TICKS: int = 14
""" Of an item, from the feet of the crowd to the board. """
LONGEST_WAVES: int = 36
""" Launches of a stage at most: with more votes for one game, each item carries several. """

SETTLE_TICKS: int = 14
RANK_TICK: int = 5
""" Rest after the last hit of a stage, and how long before its end the rows leave for their new places, which they reach while the next items fly. """

DRAW_DELAYS: tuple[int, ...] = (2, 2, 2, 3, 3, 4, 5, 7, 9, 13)
""" Ticks the light of a tie stays on each row, the last one being the winner. """

GILD_TICK: int = 6
CLOSE_TICK: int = 12
CENTER_TICK: int = 16
SPREAD_TICK: int = 26
OPEN_TICK: int = 38
WINNER_TICKS: int = 108
""" The bar of the winner turns to gold, the other rows close, it goes to the middle, its gold spreads over the board, then opens on its name until the intro card. """

PULL_TICKS: int = 48
""" The camera takes to go back during that. """

STAGES_TICKS: int = 420
CARD_TICKS: int = 160
""" The longest the stages can last, and the intro card: a camera must not let go before the next one, or before the game. """

