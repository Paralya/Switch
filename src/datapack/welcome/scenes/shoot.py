""" The rainbow tower of Guy Shooter: a climber feints the archers, jumps past a window and gets shot down to the ice like the others.

The arrows are real ones: the game makes them fly, hit and stick. None may hit a target block, which would move a piston of the map.
"""
# Imports
from dataclasses import dataclass
from math import hypot, log
from re import finditer

from stewbeet import Mem

from .cast import AIRDOX, BOMBY, ENLANIEL, JULDRAGONNE, KCHOUKY, MIZANATHOS, TREEKOZ, XIAOJUUUN, Regular
from .curve import Key, flight
from .physics import Box
from .player import AHEAD, Blow, Floor, Move, Place, Script, Take, record
from .scene import Act, Actor, Prop, Scene
from .stage import lay

# Constants
FLOORS: dict[int, tuple[str, str]] = {
	137: (".#.#######.##.####.#####.#######.###.##", "###.###.######.#######.####.####.##..##"),
	133: ("###.###.##.#####.#.##.#.###.#.####.###.", "##.#.##.##...##.##.##.###.###.##.#.####"),
	129: (".#.#.##.###.###.#.###..##.#.#.###.#####", "####.##.###.#.####.#####.##..#.####.###"),
	125: ("####.####.####.######.###.###.###..###.", "####.####.####.#####..###.###.###..####"),
	121: (".######################################", "###..##########..######################"),
}
""" Height of each storey, and the blocks of its two rows from x 10015: under the windows, then along the shaft. """
ICE: int = 114
""" The bottom of the shaft, where those who fall start again. """
SOLIDS: tuple[Box, ...] = (
	(10014, 113, -9961, 10055, 146, -9960), (10014, 113, -9953, 10055, 146, -9952),
	(10014, 113, -9960, 10015, 146, -9953), (10054, 117, -9960, 10055, 146, -9953), (10014, 113, -9960, 10055, ICE, -9953),
	*(
		(10015 + part.start(), y, z, 10015 + part.end(), y + 1, z + 1)
		for y, rows in FLOORS.items() for z, row in zip((-9960, -9959), rows, strict=True) for part in finditer("#+", row)
	),
	*((x, 129, -9954, x + 1, 130, -9953) for x in range(10015, 10054, 2)),
	*((x, y, -9960, x + 1, y + 1, -9959) for x, y in ((10026, 135), (10036, 127), (10019, 123), (10031, 123))),
	(10024, 131, -9976, 10045, 132, -9973), (10024, 132, -9978, 10045, 133, -9976), (10024, 132, -9973.625, 10045, 133.5, -9973.375),
)
""" The tower, its windows as one wall, the stones of the green storey, the pistons, then the ramp of the archers and its fence. """
AUDIENCE: str = "@a[distance=..64]"

FLIGHT: int = 5
""" Ticks an arrow takes from the ramp to the tower. """
DRAW: dict[int, str] = {0: "drawn_bow_0", 13: "drawn_bow_1", 18: "drawn_bow"}
""" The looks of a bow that is being drawn, and the tick at which each of them comes. """
HIT: int = 68
""" An arrow finds Airdox, who teased the archers. """
NEXT: int = 77
""" Another one finds Bomby, who ran right behind him. """
STUCK: tuple[tuple[float, float], ...] = (
	(10032.4, 136.3), (10038.6, 134.4), (10041.3, 139.2), (10030.7, 131.8), (10035.2, 137.5), (10026.6, 132.7), (10039.8, 126.9),
	(10022.5, 137.4), (10037.5, 136.6), (10029.4, 125.5),
)
""" Where arrows of earlier shots stick out of the tower, x and y. """


# Classes
@dataclass(frozen=True)
class Shot:
	""" An arrow, which is at its goal `FLIGHT` ticks after it left the bow. """
	archer: str
	drawn: int
	tick: int
	goal: str | Place
	""" The guy it hits, or a place it flies through. """


# Functions
def ramp(x: float) -> Place:
	return x, 132, -9974.8


def storey(y: int, x: float) -> Place:
	""" A place between the two rows of a storey, where a hole in one of them does not matter. """
	return x, y, -9959


def actors() -> tuple[Actor, ...]:
	takes: dict[str, Take] = record({**ARCHERS, **CLIMBERS}, SOLIDS, Floor("white_stained_glass", "glass"), ice=ICE)
	bow, boots = 'equipment:{mainhand:{id:"bow"}}', 'equipment:{feet:{id:"leather_boots"}}'
	return (
		Actor(path=takes["you"].path, nbt=bow, acts=(*takes["you"].acts, *shoot("you", takes)), is_viewer=True),
		*(
			Actor(path=takes[name].path, nbt=f"{who.profile},{bow}", acts=(*takes[name].acts, *shoot(name, takes)))
			for name, who in (("xiaojuuun", XIAOJUUUN), ("treekoz", TREEKOZ))
		),
		*(
			Actor(path=takes[name].path, nbt=f"{who.profile},{boots}", acts=(*takes[name].acts, *suffer(name, takes)))
			for name, who in CAST.items()
		),
	)


def shoot(name: str, takes: dict[str, Take]) -> tuple[Act, ...]:
	""" What an archer does for each of their arrows: draw the bow, then let go. """
	ns: str = Mem.ctx.project_id
	acts: list[Act] = []
	for shot in SHOTS:
		if shot.archer != name:
			continue
		for delay, look in DRAW.items():
			drawn: str = f'crossbow[charged_projectiles=[{{id:"arrow"}}],item_model="{ns}:welcome/{look}"]'
			acts.append(Act(shot.drawn + delay, f"item replace entity @s weapon.mainhand with {drawn}"))

		hand: Key = takes[name].path[shot.tick]
		goal: Place = body(takes[shot.goal].path[shot.tick + FLIGHT]) if isinstance(shot.goal, str) else shot.goal
		acts.append(Act(shot.tick, f"""
item replace entity @s weapon.mainhand with bow
{lay(arrow((hand.x, hand.y + 1.5, hand.z), goal))}
playsound minecraft:entity.arrow.shoot ambient {AUDIENCE} ~ ~ ~ 2 1.2"""))
	return tuple(acts)


def suffer(name: str, takes: dict[str, Take]) -> tuple[Act, ...]:
	""" The cry of a climber when an arrow hits them, then their crash on the ice. The game does the rest. """
	hits: list[Shot] = [shot for shot in SHOTS if shot.goal == name]
	acts: list[Act] = [Act(hit.tick + FLIGHT, f"playsound minecraft:entity.player.hurt ambient {AUDIENCE} ~ ~ ~ 0.6") for hit in hits]
	if any(hit.archer == "you" for hit in hits):
		acts.append(Act(HIT, f"playsound minecraft:entity.arrow.hit_player ambient {AUDIENCE} ~ ~ ~ 0.3 0.5"))

	landing: int | None = next((key.tick for key in takes[name].path if hits and key.y == ICE), None)
	if landing:
		acts.append(Act(landing, f"""
particle block{{block_state:"minecraft:blue_ice"}} ~ ~ ~ 0 0 0 0.15 140 force {AUDIENCE}
playsound minecraft:entity.player.big_fall ambient {AUDIENCE} ~ ~ ~ 0.7
playsound minecraft:block.glass.fall ambient {AUDIENCE} ~ ~ ~ 0.8 0.75
damage @s 1"""))
	return tuple(acts)


def body(key: Key) -> Place:
	return key.x, key.y + 0.9, key.z


def arrow(start: Place, goal: Place) -> Prop:
	""" An arrow that leaves a bow at full draw and flies through a place. The game moves it from there.

	It goes 3 blocks per tick, then loses 1% of its speed and 0.05 block of its height at each.

	>>> arrow((0, 0, 0), (0, 2, 15)).nbt
	'Motion:[0.000d,0.500d,2.958d],crit:1b,damage:0.1d,pickup:0b'
	"""
	x, y, z = (there - here for here, there in zip(start, goal, strict=True))
	fall: float = 0
	for _ in range(4):
		way: float = hypot(x, y + fall, z)
		fall = 5 * (log(1 - way / 300, 0.99) - way / 3)
	speed: str = ",".join(f"{3 * side / hypot(x, y + fall, z):.3f}d" for side in (x, y + fall, z))
	return Prop(*start, f"Motion:[{speed}],crit:1b,damage:0.1d,pickup:0b", entity="arrow")


# Scripts
ARCHERS: dict[str, Script] = {
	"you": Script(
		start=Key(0, 10032.9, 132, -9975, -30, -8),
		moves=(
			Move(0, to=(ramp(10038),), at="airdox", keys=""),
			Move(9, keys="use"),
			Move(27, at=(10036.5, 135.8, -9959)),
			Move(33, to=(ramp(10042),), at="airdox", keys=""),
			Move(38, keys="use"),
			Move(50, to=(ramp(10030),)),
			Move(56, at=(10036.5, 136, -9959)),
			Move(63, at="airdox", keys=""),
		),
		jumps=(22, 38, 66),
	),
	"xiaojuuun": Script(
		start=Key(0, 10027.5, 132, -9975.2, -10, -15),
		moves=(
			Move(0, to=(ramp(10028.8),), at="enlaniel", keys="use"),
			Move(21, to=(ramp(10038),), at=AHEAD, keys="sprint"),
			Move(29, at="airdox", keys="use"),
			Move(49, keys=""),
			Move(52, keys="use"),
			Move(62, to=(ramp(10028),)),
			Move(66, at="bomby"),
			Move(72, keys=""),
		),
		jumps=(29, 52),
	),
	"treekoz": Script(
		start=Key(0, 10043, 132, -9975, 10, -8),
		moves=(
			Move(0, to=(ramp(10041.4),), at="bomby", keys="use"),
			Move(15, to=(ramp(10036),), keys=""),
			Move(22, at="kchouky", keys="use"),
			Move(33, to=(ramp(10048),)),
			Move(44, at="airdox", keys=""),
			Move(51, keys="use"),
			Move(61, to=(ramp(10036),)),
		),
		jumps=(22, 51, 68),
	),
}
CLIMBERS: dict[str, Script] = {
	"airdox": Script(
		start=Key(0, 10048.4, 134, -9959, 90, 8),
		moves=(
			Move(0, to=(storey(134, 10036),), keys="sprint"),
			Move(34, to=(storey(134, 10037.6),), at="you", keys=""),
			# He steps out for the archers to shoot, teases them, then believes he has the time to pass
			Move(42, to=(storey(134, 10033),)),
			Move(45, keys="sneak"),
			Move(48, to=(storey(134, 10042),), keys=""),
			Move(55, to=(), keys="sneak"),
			Move(57, keys=""),
			Move(59, keys="sneak"),
			Move(61, to=(storey(134, 10030),), at=AHEAD, keys="sprint"),
			# In the air he runs towards the storeys below, and misses them all
			Move(HIT + 1, to=((10036.5, 134, -9966),), at="you"),
			Move(HIT + 14, at=(10036.5, ICE, -9957)),
			Move(HIT + 26, to=(), at="enlaniel", keys=""),
			Move(HIT + 32, keys="sneak"),
			Move(HIT + 35, keys=""),
			Move(NEXT + 28, at="bomby"),
		),
		jumps=(65,),
		blows=(Blow(HIT, source=ramp(10037.2), power=1, rise=0.02),),
		floor=Floor("yellow_concrete", "stone"),
	),
	"bomby": Script(
		start=Key(0, 10053, 134, -9959.4, 90, 8),
		moves=(
			Move(6, to=(storey(134, 10040),), keys="sprint"),
			Move(45, to=(storey(134, 10040.4),), at="treekoz", keys=""),
			Move(49, to=(storey(134, 10046),)),
			Move(53, to=(storey(134, 10036),)),
			Move(56, to=(), keys="sneak"),
			Move(58, keys=""),
			Move(61, to=(storey(134, 10028),), at=AHEAD, keys="sprint"),
			Move(NEXT + 1, to=((10037.5, 134, -9966),), at="xiaojuuun"),
			Move(NEXT + 12, at="airdox"),
			Move(NEXT + 26, to=(), keys=""),
			Move(NEXT + 31, keys="sneak"),
			Move(NEXT + 33, keys=""),
		),
		blows=(Blow(NEXT, source=ramp(10033.4), power=1, rise=0.02),),
		floor=Floor("yellow_concrete", "stone"),
	),
	"enlaniel": Script(
		start=Key(0, 10021.5, 138, -9959, -90, 8),
		moves=(
			Move(0, to=(storey(138, 10040),), keys="sprint"),
			Move(26, to=(), at="xiaojuuun", keys=""),
			Move(40, at=(10028.5, ICE, -9955)),
			Move(50, to=((10050, ICE, -9953.8),), at=AHEAD, keys="sprint"),
			Move(HIT + 29, to=(), at="airdox", keys=""),
			*(Move(tick, keys=keys) for start in range(HIT + 34, 112, 4) for tick, keys in ((start, "sneak"), (start + 2, ""))),
		),
		blows=(Blow(26, source=ramp(10028.1), power=1, rise=0.02),),
		floor=Floor("orange_concrete", "stone"),
	),
	"kchouky": Script(
		start=Key(0, 10023.6, 130, -9959, -30, 8),
		moves=(
			Move(0, at="xiaojuuun"),
			Move(17, to=(storey(130, 10044),), at=AHEAD, keys="sprint"),
			# He leans over the edge to see Airdox fall
			Move(73, to=((10038, 130, -9955),), at="airdox", keys="sneak"),
		),
		floor=Floor("green_concrete", "stone"),
	),
	"mizanathos": Script(
		start=Key(0, 10053, 126, -9958.8, 90, 8),
		moves=(Move(24, to=(storey(126, 10018),), keys="sprint"),),
		floor=Floor("light_blue_concrete", "stone"),
	),
	"juldragonne": Script(
		start=Key(0, 10021, 122, -9958.6, -90, 8),
		moves=(Move(17, to=((10050, 122, -9958.6),), keys="sprint"),),
		floor=Floor("blue_concrete", "stone"),
	),
}
CAST: dict[str, Regular] = {
	"airdox": AIRDOX, "bomby": BOMBY, "enlaniel": ENLANIEL, "kchouky": KCHOUKY, "mizanathos": MIZANATHOS, "juldragonne": JULDRAGONNE,
}
SHOTS: tuple[Shot, ...] = (
	Shot("you", drawn=9, tick=33, goal=(10036.7, 134.7, -9960.5)),
	Shot("you", drawn=38, tick=HIT - FLIGHT, goal="airdox"),
	Shot("xiaojuuun", drawn=1, tick=21, goal="enlaniel"),
	Shot("xiaojuuun", drawn=29, tick=49, goal=(10036.4, 135.4, -9960.5)),
	Shot("xiaojuuun", drawn=52, tick=NEXT - FLIGHT, goal="bomby"),
	Shot("treekoz", drawn=1, tick=15, goal=(10045.5, 135.5, -9960.5)),
	Shot("treekoz", drawn=22, tick=44, goal=(10035.5, 131.5, -9960.5)),
)

# Scenes
SHOOT: Scene = Scene(
	id="shoot",
	camera=flight(
		Key(0, 10066, 153, -10000, 45, 20),
		Key(13, 10049, 142, -9986, 30, 10),
		Key(26, 10033.8, 134.4, -9977, -8, -1),
		Key(33, 10034, 134.3, -9976.4, -10, -2),
		Key(37, 10034.9, 134.7, -9970, -14, -1),
		Key(41, 10036.35, 135.5, -9961.4, -34, 3),
		Key(44, 10035.4, 135.6, -9958.2, -80, 7),
		Key(48, 10034.5, 135.6, -9956.9, -122, 6),
		Key(54, 10034.2, 135.6, -9956.4, -138, 4),
		Key(62, 10034.1, 135.6, -9956.2, -142, 3),
		Key(68, 10034, 135.6, -9956.1, -140, 2),
		Key(72, 10033.6, 135.5, -9955.4, -108, 5),
		Key(76, 10033, 134.6, -9955.2, -96, 10),
		Key(80, 10032.5, 132, -9955.4, -97, 11),
		Key(84, 10032.5, 128.2, -9955.3, -100, 11),
		Key(88, 10032.6, 123.6, -9954.9, -105, 11),
		Key(92, 10032.8, 118.3, -9954.5, -110, 11),
		Key(95, 10033.1, 115.8, -9954.4, -112, 9),
		Key(101, 10033.5, 115.2, -9954.4, -111, 5),
		Key(118, 10034.1, 115.1, -9954.5, -107, 3),
	),
	actors=actors,
	center=(10036, 130, -9966),
	chunks="9984 -10016 10079 -9937",
	props=tuple(arrow((0.9 * x + 1003.6, 0.9 * y + 13.4, -9962.4), (x, y, -9961)) for x, y in STUCK),
)

