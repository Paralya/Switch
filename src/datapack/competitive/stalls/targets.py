""" Who a purchase can be aimed at, shown in its stand: a poster per player, a flag per group.

Storage {ns}:competitive places holds where each card goes for each number of them, so that one macro function adds any of them.
"""
# Imports
from dataclasses import dataclass

from stewbeet import JsonDict, Mem, write_function

from ..ceremony.displays import floats
from ..definitions import MAX_GROUPS
from ..signs import on_signs
from .definitions import STAND
from .displays import Alcove, Panel, common_nbt, flat_pose, shown

# Constants
RACK: float = 102.93
""" Bottom of the cards, over the label. """

LINE: float = 0.25
SPACE: float = 0.1
""" Blocks of a line and of a space of a text of size 1. """
PAPER: int = -1454182
""" #E9CF9A, as a text display takes it. """

FLAG: float = 0.7
""" Part of the height of its card that a flag takes, over the name of its group. """
LETTER: float = 0.165
""" Blocks of a bold letter of size 1, on average. """
LARGEST: int = 600
""" Thousandths of the largest size of a name, however short it is. """


# Classes
@dataclass(frozen=True, kw_only=True)
class Wall:
	""" Cards in rows over a counter. The first wall of a kind with room for all of them is the one built. """
	columns: int
	rows: int
	width: float
	height: float
	""" Of a card, with the space around it. """

	@property
	def room(self) -> int:
		return self.columns * self.rows

	def middle(self, rank: int) -> tuple[float, float]:
		""" How far right, then how high is the middle of a card. """
		return (rank % self.columns - (self.columns - 1) / 2) * self.width, RACK + (self.rows - rank // self.columns - 0.5) * self.height


POSTERS: tuple[Wall, ...] = (
	Wall(columns=6, rows=2, width=0.9, height=1.14),
	Wall(columns=8, rows=3, width=0.74, height=0.88),
	Wall(columns=12, rows=4, width=0.5, height=0.66),
)
FLAGS: tuple[Wall, ...] = (
	Wall(columns=6, rows=1, width=0.92, height=1.7),
	Wall(columns=8, rows=2, width=0.7, height=1.2),
	Wall(columns=8, rows=3, width=0.7, height=0.86),
)


# Functions
def write_targets() -> None:
	write_players()
	write_groups()


def places() -> dict[str, list[JsonDict]]:
	""" The value of storage {ns}:competitive places. """
	return {
		**{f"players_{wall.room}": [poster_place(wall, rank) for rank in range(wall.room)] for wall in POSTERS},
		**{f"groups_{wall.room}": [flag_place(wall, rank) for rank in range(wall.room)] for wall in FLAGS},
	}


def poster_place(wall: Wall, rank: int) -> JsonDict:
	alcove: Alcove = STAND["curse"].alcove
	right, up = wall.middle(rank)
	card = Panel(alcove=alcove, up=up, deep=1.1, right=right, roll=(-3, 2, 0, 3, -2)[rank % 5])

	# The paper is the background of its text, as wide as a line of spaces and as high as its lines
	width, height = wall.width - 0.09, wall.height - 0.09
	size: float = round(width / 2.4, 3)
	lines: int = round(height / (LINE * size))
	head: float = round(wall.width * 2.7, 2)
	return {
		"turn": card.rotation, "paper": card.at(0, -lines * LINE * size / 2, 0), "size": size,
		"blank": "\\n" * (lines - 4) + " " * round(width / (SPACE * size)), "face": card.at(-0.027 * head, -0.15 * head, 0.02), "head": head,
	}


def flag_place(wall: Wall, rank: int) -> JsonDict:
	""" Where a flag, the name under it and the card behind both go. """
	right, up = wall.middle(rank)
	card = Panel(alcove=STAND["gift"].alcove, up=up, deep=1.1, right=right)
	width, height = wall.width - 0.05, wall.height - 0.05
	flag: float = round(FLAG * height, 3)
	return {
		"plate": card.at(0, 0, -0.04), "corner": floats(-width / 2, -height / 2, -0.03), "scale": floats(width, height, 0.03),
		"flag": card.at(0, height / 2 - 0.05 - flag / 2, 0), "size": flag, "head": round(1.4 * width, 3), "name": card.at(0, -height / 2 + 0.03, 0.02),

		# Thousandths of the size that one letter would have to be as wide as the card
		"fit": round(1000 * (width - 0.06) / LETTER),
	}


def write_players() -> None:
	""" Write stalls/players/build, the posters of the members of the session. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls/players"
	store: str = f"storage {ns}:competitive"
	alcove: Alcove = STAND["curse"].alcove
	boards: str = "\n".join(
		f"execute if score #cards {ns}.competitive matches {least + 1}..{wall.room if wall != POSTERS[-1] else ''} run "
		+ Panel(alcove=alcove, up=RACK + wall.rows * wall.height / 2, deep=1.16).plate(
			"dark_oak_planks", wall.columns * wall.width + 0.14, wall.rows * wall.height + 0.14, thick=0.06, tags="player",
		)
		for least, wall in zip((0, *(wall.room for wall in POSTERS)), POSTERS, strict=False)
	)
	write_function(f"{path}/build", f"""
kill {shown("player")}
execute store result score #cards {ns}.competitive if data {store} members[]
{boards}
{choose("players", POSTERS)}
data modify {store} temp.left set from {store} members
execute if data {store} temp.left[0] run function {path}/next
""")

	common: str = common_nbt("player", alcove.yaw)
	words: str = '["\\n",{text:"$(wanted)",color:"#8E1F14",bold:true},"$(blank)\\n",{text:"$(name)\\n ",color:"#2A1A0C",bold:true}]'

	def pose(size: str) -> str:
		return f"transformation:{{translation:[0f,0f,0f],scale:[{size}f,{size}f,{size}f],$(turn)}}"

	read: str = f"data modify {store} temp.card merge from {store} temp.left[0]\n" + on_signs(
		f"data modify {store} temp.card.wanted set value TEXT", fr="RECHERCHÉ", en="WANTED",
	)
	write_cards("players", read, f"""
$summon text_display $(paper) {{{common},line_width:2000,background:{PAPER},text:{words},{pose("$(size)")}}}
$summon text_display $(face) {{{common},background:0,text:{{object:"player",player:{{name:"$(name)"}}}},{pose("$(head)")}}}""")


def write_groups() -> None:
	""" Write stalls/groups/build, the flags of the groups that have a member. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls/groups"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/build", f"""
kill {shown("group")}
data modify {store} temp.left set value []
{chr(10).join(f"execute if data {store} members[{{group:{group}}}] run function {path}/take {{group:{group}}}" for group in range(1, MAX_GROUPS + 1))}
execute store result score #cards {ns}.competitive if data {store} temp.left[]
{choose("groups", FLAGS)}
execute if data {store} temp.left[0] run function {path}/next
""")
	write_function(f"{path}/take", f"$data modify {store} temp.left append from {store} groups.$(group)")

	yaw: int = STAND["gift"].alcove.yaw
	fit: str = f"#fit {ns}.competitive"
	write_cards("groups", f"""
data modify {store} temp.card merge from {store} temp.left[0]
{on_signs(f"data modify {store} temp.card.words set from {store} temp.card.LANG")}
execute if score #size {ns}.competitive matches 1 run function {path}/show_player with {store} temp.card

# The longer the name, the smaller its letters
execute store result score {fit} run data get {store} temp.card.fit
execute store result score #letters {ns}.competitive run data get {store} temp.card.words
scoreboard players operation {fit} /= #letters {ns}.competitive
scoreboard players operation {fit} < #{LARGEST} {ns}.data
execute store result {store} temp.card.letters double 0.001 run scoreboard players get {fit}""", f"""
$summon block_display $(plate) {{{common_nbt("group", yaw)},block_state:"minecraft:black_concrete",transformation:{{translation:$(corner),scale:$(scale),left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}}}
$summon item_display $(flag) {{{common_nbt("group", yaw)},item:$(item),item_display:"fixed",{flat_pose("$(size)")}}}
$summon text_display $(name) {{{common_nbt("group", yaw)},line_width:2000,background:0,shadow:true,text:{{text:"$(words)",color:"$(color)",bold:true}},{flat_pose("$(letters)")}}}""")
	write_function(f"{path}/show_player", f"""
$data modify {store} temp.card.item set value {{id:"minecraft:player_head",components:{{"minecraft:profile":{{name:"$(words)"}}}}}}
data modify {store} temp.card.size set from {store} temp.card.head
""")


def write_cards(name: str, read: str, add: str) -> None:
	""" Write stalls/<name>/next, which adds a card for each row of storage temp.left, at the first of temp.places.

	Args:
		read: Commands that complete the storage temp.card, the place, with the row.
		add:  Macro lines that build a card from it.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls/{name}"
	temp: str = f"storage {ns}:competitive temp"
	write_function(f"{path}/next", f"""
execute unless data {temp}.places[0] run return 0
data modify {temp}.card set from {temp}.places[0]
{read}
function {path}/add with {temp}.card

data remove {temp}.places[0]
data remove {temp}.left[0]
execute if data {temp}.left[0] run function {path}/next
""")
	write_function(f"{path}/add", add)


def choose(name: str, walls: tuple[Wall, ...]) -> str:
	""" Commands that take the places of the first wall with room for #cards. """
	ns: str = Mem.ctx.project_id
	take: str = f"data modify storage {ns}:competitive temp.places set from storage {ns}:competitive places.{name}_"
	return "\n".join((
		f"{take}{walls[-1].room}", *(f"execute if score #cards {ns}.competitive matches ..{wall.room} run {take}{wall.room}" for wall in reversed(walls[:-1])),
	))

