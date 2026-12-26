""" The island of Bombardement: the airship fires at it once a second, and whoever stands too close to a ball is out.

The balls fly as in `modes/bombardement`, and take the players they would take there: nothing here says who gets hit.
"""
# Imports
from dataclasses import dataclass
from math import dist

from stewbeet import Mem

from .cast import ARTIGRRR, JULDRAGONNE, MIZANATHOS, RAGIEL, TREEKOZ, XIAOJUUUN, Regular
from .curve import Key, flight
from .physics import Box
from .player import AHEAD, Floor, Move, Place, Script, Take, record
from .scene import Act, Actor, Scene

# Constants
GROUND: int = 109
SEA: int = 107
SHORES: dict[int, float] = {
	2058: 2.5, 2059: 4.5, 2060: 6.5, 2061: 7.5, 2062: 8.5, 2063: 9.5, 2064: 9.5, 2065: 9.5, 2066: 8.5, 2067: 7.5, 2068: 6.5, 2069: 4.5,
}
""" Half width of the island on each of its rows of blocks, around x 10057.5. """
SOLIDS: tuple[Box, ...] = tuple((10057.5 - half, GROUND - 3, z, 10057.5 + half, GROUND, z + 1) for z, half in SHORES.items())
SHIP: Place = (10057, 131, 2026)
DEADLY: float = 1.5
""" Distance from a ball to the feet of a player it takes. """
AUDIENCE: str = "force @a[distance=..100]"
FIRE_VOLUME: float = 3.4
""" Carries to the island, 50 blocks away, where the three cannons are heard as a distant roll. """
BLAST_VOLUME: str = "0.35 1 0.12"
""" Volume, pitch, and the volume from which a fall is heard past 16 blocks: the camera is that far when the scene opens. """


# Classes
@dataclass(frozen=True)
class Shot:
	""" A ball fired from a cannon, of which only x changes, at a place of the island or of the sea. """
	tick: int
	cannon: float
	x: float
	z: float

	@property
	def muzzle(self) -> Place:
		return self.cannon, 132, 2026.5

	@property
	def course(self) -> dict[int, Place]:
		""" Where it is at each tick, in a straight line, one block per tick, until the one at which it blows up. """
		target: Place = (self.x, GROUND, self.z)
		length: float = dist(self.muzzle, target)
		places: dict[int, Place] = {}
		while not places or not is_solid(places[max(places)]):
			part: float = (len(places) + 1) / length
			x, y, z = (here + (there - here) * part for here, there in zip(self.muzzle, target, strict=True))
			places[self.tick + len(places)] = (x, y, z)
		return places


# Functions
def is_solid(place: Place) -> bool:
	x, y, z = place
	return y < SEA or (y < GROUND and abs(x - 10057.5) < SHORES.get(int(z), 0))


def at(x: float, z: float) -> Place:
	return 10000 + x, GROUND, 2000 + z


def actors() -> tuple[Actor, ...]:
	takes: dict[str, Take] = record({"you": YOU, **{name: script for name, _, script in CROWD}}, SOLIDS, Floor("grass_block", "grass"))
	return (
		Actor(path=alive(takes["you"]), acts=takes["you"].acts, is_viewer=True),
		*(Actor(path=alive(takes[name]), nbt=who.profile, acts=takes[name].acts) for name, who, _ in CROWD),
		*(ball(shots) for shots in BATTERY),
	)


def alive(take: Take) -> tuple[Key, ...]:
	""" The path of a player until a ball takes them. """
	courses: list[dict[int, Place]] = [shot.course for shots in BATTERY for shot in shots]
	hits = (key.tick for key in take.path if any(key.tick in course and dist(course[key.tick], key.place[:3]) <= DEADLY for course in courses))
	return take.path[:next(hits, len(take.path)) + 1]


def ball(shots: tuple[Shot, ...]) -> Actor:
	""" A ball that flies each of its shots in turn. Nobody sees it between two of them. """
	boom: str = f"playsound {Mem.ctx.project_id}:explosion ambient @a[distance=..64] ~ ~ ~"
	path: list[Key] = []
	acts: list[Act] = []
	for shot in shots:
		course: dict[int, Place] = shot.course
		landing: int = max(course)
		for tick in range(len(path), landing + 1):
			x, y, z = course.get(tick, shot.muzzle)
			path.append(Key(tick, x, y + 0.475, z))
		acts += (
			Act(max(shot.tick, 1), "data modify entity @s view_range set value 3f"),
			Act(shot.tick, f"particle explosion_emitter {shot.cannon} 132 2026.5 0 0 0 1 1 {AUDIENCE}\n{boom} {FIRE_VOLUME}"),
			Act(max(shot.tick, 1), f"""
particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 {AUDIENCE}
particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 {AUDIENCE}
particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 {AUDIENCE}""", until=landing),
			Act(landing, f"""
data modify entity @s view_range set value 0f
particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 {AUDIENCE}
{boom} {BLAST_VOLUME}"""),
		)
	return Actor(path=tuple(path), nbt='item:{id:"magma_block"},teleport_duration:1,view_range:0f', acts=tuple(acts), entity="item_display")


# Scripts
BATTERY: tuple[tuple[Shot, ...], ...] = (
	(Shot(-20, 10054.5, 10053.5, 2060.5), Shot(40, 10057.5, 10055.8, 2064.6)),
	(Shot(-20, 10060.5, 10062.2, 2068.3), Shot(40, 10054.5, 10051, 2061.5)),
	(Shot(-20, 10057.5, 10068, 2056.5), Shot(40, 10060.5, 10061.5, 2059.5)),
	(Shot(0, 10057.5, 10055.2, 2062.5), Shot(60, 10057.5, 10057.5, 2064.2)),
	(Shot(0, 10060.5, 10060.2, 2061.5), Shot(60, 10054.5, 10050.5, 2063)),
	(Shot(0, 10054.5, 10047.5, 2057), Shot(60, 10060.5, 10062, 2062)),
	(Shot(20, 10060.5, 10060.6, 2066), Shot(80, 10057.5, 10055, 2064)),
	(Shot(20, 10054.5, 10051, 2064.5), Shot(80, 10060.5, 10060, 2061)),
	(Shot(20, 10057.5, 10057, 2055), Shot(80, 10054.5, 10052, 2066)),
)
""" Three balls a second, as after forty seconds of a game. """
YOU: Script = Script(
	start=Key(0, 10051.5, GROUND, 2064.5, -110, -10),
	moves=(
		Move(0, to=(at(54.5, 63.5),), at=SHIP, keys="sprint"),
		Move(20, to=(at(54.8, 62.6),)),
		Move(31, to=(at(58.4, 64.8),), at=AHEAD, keys="sprint"),
		Move(47, to=(at(57.4, 65.6),), at="artigrrr", keys=""),
		Move(68, to=(at(56.2, 64.8),), at=SHIP),
		Move(74, to=(at(59.6, 66.2),), at=AHEAD, keys="sprint"),
		Move(84, to=(at(57.6, 65.6),), at=SHIP, keys=""),
		Move(91, to=(at(52, 66.7),), at=AHEAD, keys="sprint"),
	),
	jumps=(37, 78, 97),
)
CROWD: tuple[tuple[str, Regular, Script], ...] = (
	("artigrrr", ARTIGRRR, Script(
		start=Key(0, 10063.5, GROUND, 2065, 90, 0),
		moves=(
			Move(0, to=(at(60.3, 66),), at=SHIP, keys=""),
			Move(38, at="you"),
			Move(44, keys="sneak"), Move(47, keys=""), Move(50, keys="sneak"), Move(53, keys=""), Move(56, keys="sneak"), Move(58, keys=""),
			Move(61, keys="sneak"),
		),
		jumps=(24,),
	)),
	("treekoz", TREEKOZ, Script(
		start=Key(0, 10059.5, GROUND, 2061.5, -60, 0),
		moves=(Move(0, to=(at(62.7, 62),), at=SHIP, keys="sprint"), Move(24, to=(at(57, 60.5),), at=AHEAD, keys="sprint")),
		jumps=(12, 35),
	)),
	("ragiel", RAGIEL, Script(
		start=Key(0, 10055.5, GROUND, 2066.5, 180, -20),
		moves=(
			Move(0, to=(at(51, 63),), at=SHIP, keys="sprint"), Move(40, to=(at(50, 65),), at=AHEAD), Move(56, to=(at(54, 61),)),
			Move(76, to=(at(50.3, 64.5),), at=SHIP), Move(94, to=(at(54, 60.5),), at=AHEAD),
		),
		jumps=(8, 28, 45, 60, 72, 97),
	)),
	("xiaojuuun", XIAOJUUUN, Script(
		start=Key(0, 10056, GROUND, 2061, 180, -20),
		moves=(
			Move(0, to=(at(59, 59.8),), at=SHIP, keys="sprint"), Move(24, to=(at(57, 60),)), Move(48, to=(at(61.5, 61),), at=AHEAD),
			Move(66, to=(at(61.6, 60),), at=SHIP), Move(84, to=(at(58, 61),), at=AHEAD),
		),
		jumps=(15, 34, 52, 88),
	)),
	("juldragonne", JULDRAGONNE, Script(
		start=Key(0, 10050, GROUND, 2062.5, -120, 0),
		moves=(
			Move(0, to=(at(52, 61),), at=SHIP, keys="sprint"), Move(20, to=(at(50, 63.5), at(52, 66.5)), at=AHEAD), Move(46, to=(at(55, 60),)),
			Move(66, to=(at(52.5, 60.9),), at=SHIP), Move(78, to=(at(57, 59.5),), at=AHEAD),
		),
		jumps=(10, 27, 50, 58, 83),
	)),
	("mizanathos", MIZANATHOS, Script(
		start=Key(0, 10065, GROUND, 2063.5, 180, -20),
		moves=(
			Move(0, to=(at(64, 65),), at=SHIP, keys="sprint"), Move(33, to=(at(65.6, 65.3),)), Move(50, to=(at(63.5, 62.5), at(65, 65)), at=AHEAD),
			Move(74, to=(at(63.8, 63.3),), at=SHIP), Move(92, to=(at(65.5, 65.3),), at=AHEAD),
		),
		jumps=(18, 37, 55, 63, 94),
	)),
)
""" Those who play around, their skin and what they do. """

# Scenes
DODGE: Scene = Scene(
	id="dodge",
	camera=flight(
		Key(0, 10026, 134, 2094, -152, 0),
		Key(13, 10039, 121, 2084.5, -158, -2),
		Key(26, 10049.5, 113.8, 2077.5, -167, -7),
		Key(40, 10054.6, 111.4, 2073, -176, -11),
		Key(56, 10056.8, 110.7, 2070.8, -183, -12),
		Key(72, 10056.6, 110.4, 2070, -180, -15),
		Key(90, 10057, 110.4, 2070, -180, -17),
		Key(107, 10057.2, 110.4, 2070.4, -180, -13),
		Key(118, 10057.2, 110.4, 2070.5, -180, -12),
	),
	actors=actors,
	center=(10057, 118, 2048),
	chunks="9984 1984 10127 2111",
)

