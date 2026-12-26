""" A duel of Spleef: two players dig the snow away under each other, until one of them falls into the lava.

The map keeps all its blocks. What breaks is a piece of floor made of displays, laid against the south edge of the real one.
"""
# Imports
from stewbeet import Mem

from .cast import BOMBY, KCHOUKY, LUXIO, REDEMOLES, THITANAS, Regular
from .curve import Key, flight
from .physics import Block, Box
from .player import AHEAD, Floor, Move, Place, Script, Take, record
from .scene import Act, Actor, Prop, Scene
from .stage import lay

# Constants
FLOOR: int = 76
""" Height of the snow they run on. """
LAVA: float = 69.9
EDGE: int = -5939
""" The real floor ends there, and displays go on. """
FIELD: frozenset[Block] = frozenset((x, FLOOR - 1, z) for x in range(2034, 2061) for z in range(-5970, -5945))
""" The part of the real floor where those in the distance dig. """
SOLIDS: tuple[Box, ...] = (
	(2020, FLOOR - 1, -5980, 2061, FLOOR, -5970), (2020, FLOOR - 1, -5970, 2034, FLOOR, -5945), (2020, FLOOR - 1, -5945, 2061, FLOOR, EDGE),
	(2020, FLOOR - 4, -5980, 2061, FLOOR - 3, EDGE),
)
HOLES: frozenset[tuple[int, int]] = frozenset((
	(2033, -5936), (2034, -5936), (2034, -5935), (2037, -5938), (2038, -5938), (2040, -5934), (2041, -5934), (2041, -5935),
	(2044, -5938), (2045, -5938), (2045, -5939), (2047, -5934), (2048, -5934), (2048, -5936), (2049, -5936), (2051, -5938),
	(2053, -5935), (2053, -5934),
))
""" What earlier duels already dug, x and z. """
SNOW: frozenset[Block] = frozenset((x, FLOOR - 1, z) for x in range(2030, 2057) for z in range(EDGE, EDGE + 6) if (x, z) not in HOLES)
AUDIENCE: str = "@a[distance=..64]"
BREAK_VOLUME: int = 4
""" Carries further than in the game, for the digging to be heard over the music. """


# Functions
def spot(x: float, z: float) -> Place:
	return x, FLOOR, z


def actors() -> tuple[Actor, ...]:
	takes: dict[str, Take] = record({"you": YOU, "luxio": LUXIO_DUEL, **OTHERS}, SOLIDS, Floor("snow_block", "snow"), SNOW | FIELD)
	you, luxio = takes["you"], takes["luxio"]
	burnt: int = next(key.tick for key in luxio.path if key.y < LAVA)
	return (
		Actor(path=you.path, nbt=shovel("ruby"), acts=(*you.acts, *breaks(you)), is_viewer=True),
		Actor(path=luxio.path[:burnt + 1], nbt=f"{LUXIO.profile},{shovel('emerald')}", acts=(*luxio.acts, *breaks(luxio), Act(burnt, f"""
particle lava ~ {LAVA} ~ 0.3 0.1 0.3 0 24 force {AUDIENCE}
particle large_smoke ~ {LAVA} ~ 0.3 0.3 0.3 0.03 12 force {AUDIENCE}
playsound minecraft:entity.player.hurt_on_fire ambient {AUDIENCE} ~ ~ ~ 2
playsound minecraft:entity.generic.burn ambient {AUDIENCE} ~ ~ ~ 1 2"""))),
		*(
			Actor(path=takes[name].path, nbt=f"{who.profile},{shovel(gem)}", acts=(*takes[name].acts, *breaks(takes[name])))
			for name, who, gem in CROWD
		),
	)


def shovel(gem: str) -> str:
	""" The shovel of the mode, with one of the looks its shop sells. """
	ns: str = Mem.ctx.project_id
	return f'equipment:{{mainhand:{{id:"diamond_shovel",components:{{item_model:"{ns}:{gem}_shovel",enchantments:{{efficiency:10}}}}}}}}'


def breaks(take: Take) -> tuple[Act, ...]:
	""" The blocks a player breaks burst as they do in the game. """
	return tuple(Act(tick, f"""
particle block{{block_state:"minecraft:snow_block"}} {x + 0.5} {y + 0.5} {z + 0.5} 0.25 0.25 0.25 1 48 force {AUDIENCE}
{remove(x, y, z)}""") for tick, (x, y, z) in take.broken)


def remove(x: int, y: int, z: int) -> str:
	""" Take a display away, or let the real floor look open: from so low, all that shows of a hole in the distance is a grey patch. """
	ns: str = Mem.ctx.project_id
	if (x, y, z) in SNOW:
		return f"""execute positioned {x}.0 {y}.0 {z}.0 run kill @e[type=block_display,tag={ns}.welcome.prop,distance=..0.1]
playsound minecraft:block.snow.break ambient {AUDIENCE} {x + 0.5} {y + 0.5} {z + 0.5} {BREAK_VOLUME} 0.8"""

	turn: str = "left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]"
	patch: str = f'block_state:"minecraft:snow_block",transformation:{{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],{turn}}}'
	return lay(Prop(x, y + 1, z, patch, light=9))


# Scripts
YOU: Script = Script(
	start=Key(0, 2028.5, FLOOR, -5939.6, -90, 15),
	moves=(
		Move(0, to=(spot(2032, -5937.6), spot(2036, -5936.6)), keys="sprint"),
		Move(23, to=(spot(2039.3, -5936.3),), at="luxio", keys="sprint attack"),
		Move(38, to=(spot(2039.9, -5938.6),)),
		Move(44, to=(spot(2040.9, -5935.5),)),
		Move(48, to=(spot(2043, -5933.5),)),
		Move(58, to=(spot(2045.3, -5934.9),)),
		Move(66, to=(spot(2045.3, -5937.6),)),
		Move(84, to=(), keys=""),
		Move(89, at=(2047.7, 70, -5934.5), keys="sneak"),
		Move(91, keys=""),
		Move(93, keys="sneak"),
		Move(95, to=(spot(2049.6, -5934.4),), at=AHEAD, keys="sprint"),
	),
	jumps=(8, 21, 45, 58, 67),
)
""" They fall on Luxio's heels, and look at him burn before they go on. """
LUXIO_DUEL: Script = Script(
	start=Key(0, 2034, FLOOR, -5936.5, -90, 10),
	moves=(
		Move(0, to=(spot(2040, -5936),), keys="sprint"),
		Move(18, to=(spot(2042.5, -5937),), at="you"),
		Move(29, keys="sprint attack"),
		Move(39, to=(spot(2043.2, -5933.8),)),
		Move(45, to=(spot(2047.3, -5940.4),)),
		Move(51, to=(spot(2050.2, -5933.5),)),
		Move(59, to=(spot(2050.2, -5936.2),)),
		Move(63, to=(spot(2052.7, -5935.9),)),
		Move(72, to=(), at=(2053.6, 74, -5933.6), keys=""),
		Move(76, to=(spot(2053.1, -5933.1),), at=AHEAD, keys="sprint"),
	),
	jumps=(56, 69),
)
""" He digs back, gives ground, and jumps for the next block when it is already gone. """
OTHERS: dict[str, Script] = {
	"redemoles": Script(
		start=Key(0, 2040.5, FLOOR, -5949, -100, 25),
		moves=(
			Move(0, to=(spot(2043, -5951),), at="thitanas", keys="sprint"),
			Move(13, to=(spot(2045.7, -5948.3),), keys="sprint attack"),
			Move(25, to=(spot(2045, -5951),)),
			Move(28, keys="sprint"),
			Move(34, to=(spot(2048.3, -5948.8),)),
			Move(42, to=(spot(2048.5, -5953.5),)),
			Move(43, keys="sprint attack"),
			Move(57, keys="sprint"),
			Move(66, to=(spot(2052.5, -5951.6),), keys="sprint attack"),
			Move(77, to=(spot(2054.7, -5954.3),), keys="sprint"),
			Move(92, to=(spot(2054.3, -5952.4),)),
		),
		jumps=(17, 39, 56, 64),
	),
	"thitanas": Script(
		start=Key(0, 2046, FLOOR, -5950.5, 80, 25),
		moves=(
			Move(0, to=(spot(2047.5, -5953),), at="redemoles", keys="sprint"),
			Move(19, to=(spot(2049.7, -5950),), keys="sprint attack"),
			Move(25, to=(spot(2051.9, -5953.6),), keys="sprint"),
			Move(37, keys="sprint attack"),
			Move(39, to=(spot(2055.7, -5951.8),), keys="sprint"),
			Move(59, to=(spot(2054.3, -5954.2),)),
			Move(60, keys="sprint attack"),
			Move(68, to=(spot(2058.3, -5952.5),)),
			Move(77, keys="sprint"),
			Move(85, to=(spot(2059.9, -5955.3),), keys="sprint attack"),
		),
		jumps=(11, 27, 51, 58, 82, 99),
	),
	"bomby": Script(
		start=Key(0, 2047, FLOOR, -5963, 95, 25),
		moves=(
			Move(0, to=(spot(2044.5, -5961.7),), at="kchouky", keys="sprint"),
			Move(12, to=(spot(2043.6, -5964.9),), keys="sprint attack"),
			Move(23, keys="sprint"),
			Move(29, to=(spot(2040, -5963.8),), keys="sprint attack"),
			Move(39, to=(spot(2038.6, -5966.5),), keys="sprint"),
			Move(45, keys="sprint attack"),
			Move(50, to=(spot(2041.4, -5969.5),), keys="sprint"),
			Move(63, keys="sprint attack"),
			Move(75, to=(spot(2045.1, -5965.7),), keys="sprint"),
			Move(85, to=(spot(2046.8, -5969.7),), keys="sprint attack"),
			Move(96, keys="sprint"),
		),
		jumps=(9, 24, 48, 61, 91),
	),
	"kchouky": Script(
		start=Key(0, 2041, FLOOR, -5964, -80, 25),
		moves=(
			Move(0, to=(spot(2039.5, -5966),), at="bomby", keys="sprint"),
			Move(19, to=(spot(2038.3, -5963.4),), keys="sprint attack"),
			Move(24, to=(spot(2035.1, -5965.6),), keys="sprint"),
			Move(37, keys="sprint attack"),
			Move(45, to=(spot(2035, -5969.7),), keys="sprint"),
			Move(54, keys="sprint attack"),
			Move(63, to=(spot(2044.8, -5969.3),), keys="sprint"),
			Move(68, keys="sprint attack"),
			Move(77, to=(spot(2045.5, -5969.1),), keys="sprint"),
			Move(92, to=(spot(2047.4, -5966.2),), keys="sprint attack"),
		),
		jumps=(12, 33, 65, 87, 103),
	),
}
""" Two more duels, in the distance. One of the four falls at tick 99, behind the winner of the first. """
CROWD: tuple[tuple[str, Regular, str], ...] = (
	("redemoles", REDEMOLES, "topaz"), ("thitanas", THITANAS, "sapphire"), ("bomby", BOMBY, "obsidian"), ("kchouky", KCHOUKY, "ruby"),
)
""" Those who play in the distance, their skin and their shovel. """

# Scenes
DIG: Scene = Scene(
	id="dig",
	camera=flight(
		Key(0, 2010, 98, -5916, 242, 30),
		Key(13, 2022.5, 86, -5927, 240, 22),
		Key(26, 2034.2, 78.5, -5934.6, 238, 6),
		Key(36, 2036.7, 79, -5934, 228, 18),
		Key(46, 2039.7, 79.2, -5933.2, 199, 13),
		Key(56, 2042.4, 78.8, -5932.4, 184, 13),
		Key(66, 2044.4, 78.3, -5931.6, 178, 8),
		Key(77, 2046, 77.6, -5931.2, 178, 2),
		Key(88, 2046.8, 77.3, -5930.3, 180, 28),
		Key(97, 2046.7, 77.2, -5932.5, 165, 8),
		Key(105, 2047.4, 77.1, -5932.6, 176, -4),
		Key(118, 2048.4, 77, -5931.6, 200, -4),
	),
	actors=actors,
	center=(2042, 78, -5946),
	chunks="1984 -6016 2095 -5889",
	props=tuple(Prop(x, y, z, 'block_state:"minecraft:snow_block"') for x, y, z in sorted(SNOW)),
)

