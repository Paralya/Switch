""" The stands that sell what changes a vote. While a player looks at them, their papers go in the ballot box, multiply or get cut, then come back. """
# Imports
from stewbeet import Mem, write_function

from ...utils.easing import Curve, ease_in, ease_in_out, ease_out, overshoot, steps
from ...utils.timeline import timeline_start, write_timeline
from ..objects.definitions import THING
from .definitions import PRICE, STAND, Stand
from .displays import PEDESTAL, Alcove, Panel, flat_pose, shown

# Constants
type Place = tuple[float, float, float]
""" Right, up and deep in an alcove. """
type Event = tuple[int, str]

PAPER: str = '{id:"minecraft:paper"}'

BALLOTS: dict[str, int] = {"double": 2, "triple": 3}
""" By the key of the stand. """
PAPER_STANDS: tuple[str, ...] = (*BALLOTS, "boost", "halve")

OVER_SLOT: Place = (0, 103.8, 1.5)
IN_BOX: Place = (0, 102.75, 1.5)

ROW: tuple[float, ...] = (-1.26, -0.42, 0.42, 1.26)
ROW_UP: float = 103.45
TOOL: Place = (0, 104.7, 1.5)
TOOL_SIZE: float = 1.4
""" Where the papers of the other stands are side by side, and the tool over them that doubles or halves them. """

REST_TICK: int = 46
""" When everything goes back. """


# Functions
def paper_scene(stand: Stand) -> list[str]:
	""" Commands that build one of these stands. """
	alcove: Alcove = stand.alcove
	if stand.key in BALLOTS:
		return [
			alcove.box("polished_deepslate", 1.25, 0.6, 0.8, up=PEDESTAL, deep=1.5),
			alcove.box("gold_block", 1.37, 0.09, 0.92, up=PEDESTAL + 0.6, deep=1.5),
			alcove.box("black_concrete", 0.9, 0.006, 0.14, up=PEDESTAL + 0.69, deep=1.5),
			Panel(alcove=alcove, up=PEDESTAL + 0.32, deep=1.1).words({"text": "VOTE", "color": PRICE, "bold": True}, 1.2, up=-0.15),
			*(paper(alcove, stand.key, rank, held(stand.key, rank)) for rank in range(BALLOTS[stand.key])),
		]

	places: tuple[Place, ...] = doubled_rest() if stand.key == "boost" else halved_rest()
	right, up, deep = TOOL
	return [
		alcove.box("polished_deepslate", 3.6, 0.3, 0.7, up=PEDESTAL, deep=1.5),
		alcove.box("gold_block", 3.7, 0.07, 0.8, up=PEDESTAL + 0.3, deep=1.5),
		alcove.item(THING[stand.key].snbt(), TOOL_SIZE, up=up, deep=deep, right=right, tags=f"tool.{stand.key}"),
		*(paper(alcove, stand.key, rank, place) for rank, place in enumerate(places)),
	]


def paper(alcove: Alcove, key: str, rank: int, place: Place) -> str:
	right, up, deep = place
	return alcove.item(PAPER, 0.95, up=up, deep=deep, right=right, tags=f"paper.{key}_{rank}")


def held(key: str, rank: int) -> Place:
	""" A ballot over its box, beside the others. """
	spread: float = rank - (BALLOTS[key] - 1) / 2
	return 0.72 * spread, 104.1 - 0.12 * abs(spread), 1.45 - 0.05 * rank


def doubled_rest() -> tuple[Place, ...]:
	""" Two papers, the two others hidden behind them. """
	return (ROW[1], ROW_UP, 1.5), (ROW[2], ROW_UP, 1.5), (ROW[1], ROW_UP, 1.53), (ROW[2], ROW_UP, 1.53)


def halved_rest() -> tuple[Place, ...]:
	return tuple((right, ROW_UP, 1.5) for right in ROW)


def write_papers() -> None:
	""" Write stalls/papers/main, run on every tick, and the timeline of each stand. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls/papers"
	lines: list[str] = []
	for key in PAPER_STANDS:
		stand: Stand = STAND[key]
		timeline: str = f"shop_{key}"
		active: str = f"score #{timeline}_active {ns}.data matches 1"
		viewers: str = f"@a[tag=!detached,scores={{{ns}.competitive.looked_at={stand.trigger}}}]"
		lines += [
			f"execute unless {active} if entity {viewers} run function {path}/{key}/start",
			f"execute if {active} in {ns}:game run function {path}/{key}/tick",
		]
		write_function(f"{path}/{key}/start", timeline_start(timeline))
		write_timeline(timeline, f"{path}/{key}", [
			*sorted(stand_events(stand, viewers), key=lambda event: event[0]), (REST_TICK + 24, f"scoreboard players set #{timeline}_active {ns}.data 0"),
		])
	write_function(f"{path}/main", "\n".join(lines))


def stand_events(stand: Stand, viewers: str) -> list[Event]:
	match stand.key:
		case "boost":
			return double_events(stand, viewers)
		case "halve":
			return halve_events(stand, viewers)
		case _:
			return vote_events(stand, viewers)


def vote_events(stand: Stand, viewers: str) -> list[Event]:
	""" The ballots go in the box one after the other, then come out together. """
	events: list[Event] = []
	for rank in range(BALLOTS[stand.key]):
		tag: str = f"paper.{stand.key}_{rank}"
		place: Place = held(stand.key, rank)
		start: int = 1 + 9 * rank
		events += [
			(start, hear(viewers, "item.book.page_turn", 0.5, 1.3)),
			*glide(stand.alcove, tag, place, OVER_SLOT, start, 6, ease_in_out, arc=0.35),
			*glide(stand.alcove, tag, OVER_SLOT, IN_BOX, start + 6, 6, ease_in),
			(start + 11, hear(viewers, "block.decorated_pot.insert", 0.7, 1 + 0.2 * rank)),
			*glide(stand.alcove, tag, IN_BOX, OVER_SLOT, REST_TICK, 6, ease_out),
			*glide(stand.alcove, tag, OVER_SLOT, place, REST_TICK + 6, 8, ease_in_out),
		]
	return events


def double_events(stand: Stand, viewers: str) -> list[Event]:
	""" The rocket bursts, and each paper becomes two. """
	right, up, deep = TOOL
	tool: str = f"tool.{stand.key}"
	burst: int = 9
	events: list[Event] = [
		(1, hear(viewers, "entity.firework_rocket.launch", 0.4, 1.2)),
		*glide(stand.alcove, tool, TOOL, (right, up + 0.9, deep), 1, 8, ease_in),
		(burst, "\n".join((
			f"execute at {shown(tool, ',limit=1')} run particle firework ~ ~ ~ 0.1 0.1 0.1 0.08 14 force {viewers}",
			f"data merge entity {shown(tool, ',limit=1')} {{start_interpolation:0,interpolation_duration:2,{flat_pose(0)}}}",
			f"{hear(viewers, 'entity.firework_rocket.twinkle', 0.35, 1.3)}",
		))),
		(burst + 4, f"tp {shown(tool, ',limit=1')} {stand.alcove.at(*TOOL)}"),
		*((tick, f"data merge entity {shown(tool, ',limit=1')} {{start_interpolation:0,interpolation_duration:2,{flat_pose(round(TOOL_SIZE * part, 3))}}}") for tick, part in steps(REST_TICK + 4, 8, overshoot)),
	]
	rest: tuple[Place, ...] = doubled_rest()
	for rank, side in ((2, 0), (3, 3)):
		tag: str = f"paper.{stand.key}_{rank}"
		apart: Place = (ROW[side], ROW_UP, 1.53)
		events += [
			*glide(stand.alcove, tag, rest[rank], apart, burst, 10, overshoot),
			*glide(stand.alcove, tag, apart, rest[rank], REST_TICK, 8, ease_in_out),
		]
	return events


def halve_events(stand: Stand, viewers: str) -> list[Event]:
	""" The shears cut the row in two, and its right half falls behind the counter. """
	tool: str = f"tool.{stand.key}"
	middle: Place = (0, ROW_UP, 1.4)
	snip: int = 9
	events: list[Event] = [
		*glide(stand.alcove, tool, TOOL, middle, 1, 8, ease_in_out),
		(snip, hear(viewers, "entity.sheep.shear", 0.6, 1.1)),
		*glide(stand.alcove, tool, middle, TOOL, snip + 6, 10, ease_in_out),
	]
	for rank in (2, 3):
		tag: str = f"paper.{stand.key}_{rank}"
		place: Place = (ROW[rank], ROW_UP, 1.5)
		fallen: Place = (ROW[rank] + 0.2, 101.7, 1.5)
		events += [
			*glide(stand.alcove, tag, place, fallen, snip + 1 + 2 * (rank - 2), 10, ease_in),
			*glide(stand.alcove, tag, fallen, place, REST_TICK + 2 * (rank - 2), 10, overshoot),
		]
	return events


def glide(alcove: Alcove, tag: str, start: Place, end: Place, tick: int, ticks: int, curve: Curve, arc: float = 0) -> list[Event]:
	""" Takes a display from a place to another.

	Args:
		arc: Blocks the middle of the way is above the straight line.
	"""
	moves: list[Event] = []
	for at, part in steps(tick, ticks, curve):
		right, up, deep = (here + (there - here) * part for here, there in zip(start, end, strict=True))
		moves.append((at, f"tp {shown(tag, ',limit=1')} {alcove.at(right, up + arc * 4 * part * (1 - part), deep)}"))
	return moves


def hear(viewers: str, sound: str, volume: float, pitch: float) -> str:
	return f"execute as {viewers} at @s run playsound minecraft:{sound} ambient @s ~ ~ ~ {volume} {pitch:.1f}"

