""" The collapse: the wave of each heartbeat tears blocks off the lobby. They turn around the hero, then light does too, until the hero falls in on themselves. """
# Imports
import math
from dataclasses import dataclass

from stewbeet import Mem, write_function

from ...utils.easing import ease_in, ease_in_out, steps
from ...utils.rotation import Quaternion, multiplied, spun
from ...utils.score import Cue
from ..definitions import BEAT_TICKS, CONVERGE_TICK, IMPACT_TICK, IMPLODE_TICK, LIFT_HEIGHT, ORBIT_TICK, SEAT_TICK
from ..props import cube, display_nbt, ease, share, stage_entity, viewers
from ..relics import downfall_events
from ..shots import CLIMB, WITHDRAW
from ..soundtrack import cue_events
from .collapse_glsl import BENT_LENS, DISC_PAINT, JETS_AFTER, TORN_LIGHT
from .opening import Event, Opening


# Classes
@dataclass(frozen=True)
class Torn:
	""" A block of the lobby and where it is, in blocks from the spawn. A copy of it leaves from inside it. """
	block: str
	east: int
	up: int
	south: int

	@property
	def radius(self) -> float:
		return math.hypot(self.east, self.south)

	@property
	def yaw(self) -> float:
		""" Rotation of a display whose own east points at the block. """
		return math.degrees(math.atan2(self.south, self.east))

	@property
	def upright(self) -> Quaternion:
		""" What turns the copy back along the axes of the world in such a display. """
		return spun((0, 1, 0), self.yaw)


# Constants
RINGS: tuple[tuple[Torn, ...], ...] = (
	# The roof of the kiosk
	(
		Torn("stone_brick_slab", 2, 4, 2), Torn("stone_brick_slab", 0, 3, 3), Torn("stone_brick_slab", -2, 4, 2), Torn("stone_brick_slab", -3, 3, 0),
		Torn("stone_brick_slab", -2, 4, -2), Torn("stone_brick_slab", 0, 3, -3), Torn("stone_brick_slab", 2, 4, -2), Torn("stone_brick_slab", 3, 3, 0),
	),

	# The arches of its four gates
	(
		Torn("stone_bricks", 7, 4, 1), Torn("stone_brick_slab", 7, 4, 2), Torn("stone_brick_slab", 2, 4, 7), Torn("stone_bricks", 1, 4, 7),
		Torn("stone_bricks", -1, 4, 7), Torn("stone_bricks", -7, 4, 1), Torn("stone_bricks", -7, 4, -1), Torn("stone_brick_slab", -7, 4, -2),
		Torn("stone_brick_slab", -2, 4, -7), Torn("stone_bricks", -1, 4, -7), Torn("stone_bricks", 1, 4, -7), Torn("stone_bricks", 7, 4, -1),
	),

	# The first boards of the alleys
	(
		Torn("spruce_planks", 16, 0, 2), Torn("oak_wood", 15, 3, 9), Torn("orange_concrete", 7, -1, 12), Torn("snow_block", 4, 0, 16),
		Torn("packed_ice", -5, 0, 14), Torn("grass_block", -12, 0, 8), Torn("quartz_block", -13, 0, 5), Torn("podzol", -16, 0, -3),
		Torn("crimson_nylium", -12, 0, -7), Torn("lime_concrete", -8, 2, -11), Torn("spruce_planks", -1, 0, -10), Torn("white_concrete", 6, 1, -10),
		Torn("oak_planks", 12, 0, -7), Torn("spruce_planks", 15, 0, -5),
	),

	# Their far ends, and the jumps that hang over them
	(
		Torn("grass_block", 24, 0, 3), Torn("oak_wood", 24, 3, 9), Torn("yellow_concrete", 19, 12, 23), Torn("spruce_planks", 7, 0, 25),
		Torn("spruce_planks", 1, 0, 20), Torn("podzol", -7, 0, 23), Torn("red_concrete", -15, 17, 16), Torn("red_concrete", -26, 20, 15),
		Torn("cut_sandstone", -34, 0, 7), Torn("yellow_wool", -35, 0, -5), Torn("lime_concrete", -21, 6, -18), Torn("lime_concrete", -20, 7, -21),
		Torn("blue_concrete", -2, 7, -34), Torn("spruce_planks", -1, 0, -20), Torn("white_concrete", 13, 3, -22), Torn("slime_block", 15, 3, -14),
		Torn("white_concrete", 21, 14, -14), Torn("sculk", 34, 0, -7),
	),
)
""" What each heartbeat tears off, nearest first. """

BLOCKS: tuple[Torn, ...] = tuple(torn for ring in RINGS for torn in ring)

PACES: tuple[float, ...] = (0.6, 1.1, 1.9, 2.8)
""" Blocks a tick of the wave of each heartbeat, faster and faster as the camera goes away. """

SIZES: tuple[float, ...] = (1, 1.25, 1.6, 2.2)
SPINS: tuple[float, ...] = (3.2, 2.1, 1.4, 0.9)
""" How large the blocks of a ring grow as they rise, for the camera to see them from afar, and how many degrees a tick they turn. """

RISE_TICKS: int = 16
FALL_TICKS: int = 35
FALL_TICK: int = IMPLODE_TICK - FALL_TICKS
""" How long a block takes to rise, then to fall into the hero, and when it starts to. """

BLAST: int = 20
BLAST_TICKS: int = 48
""" Blocks the impact throws back over the lobby, and how long they fly. """


# Functions
def tumble(index: int, turns: float) -> Quaternion:
	""" The rotation of a block after a number of half turns around an axis of its own. """
	return spun((share(index, 0.618) - 0.5, share(index, 0.755) - 0.5, 0.4), 180 * turns)


def tear_tick(ring: int) -> int:
	""" When the wave of a heartbeat, `wave_of` in the shaders, passes over the ring it tears off. """
	blocks: float = sum(torn.radius for torn in RINGS[ring]) / len(RINGS[ring])
	return BEAT_TICKS[ring] + next(since for since in range(36) if PACES[ring] * (since + 5 - 5 * math.exp(-since / 4)) >= blocks)


def move(index: int, ticks: int, size: float, radius: float, height: float, turned: Quaternion) -> str:
	""" Command that sends a block, over `ticks` ticks, to a distance from the axis of the kiosk and to a height above the spawn. """
	return f"data merge entity {stage_entity(f'torn_{index}').replace(']', ',limit=1]')} {ease(ticks, cube(size), (radius, height, 0), turned)}"


def write_rise(path: str, ring: int) -> list[Event]:
	""" Write how the blocks of a ring leave the lobby, then keep going up until the cut, and return when. """
	start: int = tear_tick(ring)
	rising: list[tuple[int, Torn]] = [(index, torn) for index, torn in enumerate(BLOCKS) if torn in RINGS[ring]]
	events: list[Event] = [(range(start, ORBIT_TICK), f"execute as {stage_entity(f'ring_{ring}')} at @s run rotate @s ~{SPINS[ring]} ~")]
	for part, (tick, risen) in enumerate(steps(start, RISE_TICKS, ease_in_out, every=4)):
		write_function(f"{path}/rise_{ring}_{part}", "\n".join(
			move(
				index, 4, size=0.98 + (SIZES[ring] - 0.98) * risen, radius=torn.radius + 1.2 * risen,
				height=torn.up + 0.5 + (5 + 5 * share(index, 0.618)) * risen, turned=multiplied(tumble(index, 0.4 * risen), torn.upright),
			)
			for index, torn in rising
		))
		events.append((tick, f"function {path}/rise_{ring}_{part}"))

	left: int = ORBIT_TICK - start - RISE_TICKS
	if left > 0:
		write_function(f"{path}/drift_{ring}", "\n".join(
			move(index, left, SIZES[ring], torn.radius + 1.2, torn.up + 8 + 5 * share(index, 0.618), multiplied(tumble(index, 0.4 + 0.02 * left), torn.upright))
			for index, torn in rising
		))
		events.append((start + RISE_TICKS, f"function {path}/drift_{ring}"))

	write_function(f"{path}/crack_{ring}", "\n".join(
		f'particle block{{block_state:"{torn.block}"}} ~{torn.east} ~{torn.up + 1} ~{torn.south} 0.4 0.2 0.4 0.1 {6 + 6 * ring} force {viewers()}'
		for torn in RINGS[ring]
	))
	return [*events, (start, f"function {path}/crack_{ring}")]


def orbit(index: int, risen: float) -> tuple[float, float]:
	""" Distance and height of a block that turns around the heroes: farther than the last camera, and under it. """
	return 8.5 + 6.5 * share(index, 0.618), 1 + 12 * share(index, 0.755) + 5 * risen


def write_fall(path: str) -> list[Event]:
	""" Write how every block goes up along with the heroes, then falls into them faster and faster, and return when. """
	everyone: str = f"execute as {stage_entity('torn')} at @s run rotate @s"
	climb: int = FALL_TICK - ORBIT_TICK - 2
	write_function(f"{path}/gather", "\n".join(move(index, 1, 0.9, *orbit(index, 0), tumble(index, 0)) for index in range(len(BLOCKS))))
	write_function(f"{path}/follow", "\n".join(move(index, climb, 0.9, *orbit(index, 1), tumble(index, 0.9)) for index in range(len(BLOCKS))))
	events: list[Event] = [
		(ORBIT_TICK, f"function {path}/gather"),
		(ORBIT_TICK + 2, f"function {path}/follow"),
		(range(ORBIT_TICK, FALL_TICK), f"{everyone} ~1.6 ~"),
	]
	for part, (tick, fallen) in enumerate(steps(FALL_TICK, FALL_TICKS, ease_in, every=5)):
		lines: list[str] = []
		for index in range(len(BLOCKS)):
			radius, height = orbit(index, 1)
			lines.append(move(
				index, 5, size=0.9 - 0.8 * fallen, radius=radius * (1 - fallen) + 0.2,
				height=height + (LIFT_HEIGHT + 1 - height) * fallen, turned=tumble(index, 0.9 + fallen),
			))
		write_function(f"{path}/fall_{part}", "\n".join(lines))
		events += [(tick, f"function {path}/fall_{part}"), (range(tick, tick + 5), f"{everyone} ~{2 + 13 * fallen:.1f} ~")]
	return events


def thrown(index: int, since: float) -> tuple[float, float]:
	""" Distance and height of a block that the impact threw, which the air slows down and which falls. """
	far: float = 13 + 20 * share(index, 0.755)
	return far * (1 - math.exp(-since / 16)), LIFT_HEIGHT + 1 + (0.2 + 0.5 * share(index, 0.569)) * since - 0.016 * since**2


def write_blast(path: str) -> list[Event]:
	""" Write how some of the blocks fly back over the lobby from where all of them met, away from the last camera, and return when. """
	chosen: tuple[Torn, ...] = BLOCKS[::len(BLOCKS) // BLAST][:BLAST]
	write_function(f"{path}/blast", "\n".join(
		f"summon item_display ~ ~ ~ {display_nbt(
			f'torn torn_{index}', f'minecraft:{torn.block}', cube(0.1), f'{230 * index / BLAST - 25:.0f}f,0f', (0.3, LIFT_HEIGHT + 1, 0),
		)}"
		for index, torn in enumerate(chosen)
	))
	events: list[Event] = [(IMPACT_TICK, f"function {path}/blast")]
	for part, since in enumerate(range(4, BLAST_TICKS + 1, 4)):
		size: float = 1.1 * min(1, (BLAST_TICKS - since) / 12)
		write_function(f"{path}/blast_{part}", "\n".join(move(index, 4, size, *thrown(index, since), tumble(index, 0.07 * since)) for index in range(BLAST)))
		events.append((IMPACT_TICK + since - 3, f"function {path}/blast_{part}"))
	return [*events, (IMPACT_TICK + BLAST_TICKS + 1, f"kill {stage_entity('torn')}")]


def collapse_events() -> list[Event]:
	path: str = f"{Mem.ctx.project_id}:prestige/stage/collapse"
	write_function(f"{path}/plant", "\n".join(
		f"summon item_display ~ ~ ~ {display_nbt(
			f'torn torn_{index} ring_{ring}', f'minecraft:{torn.block}', cube(0.98), f'{torn.yaw:.2f}f,0f', (torn.radius, torn.up + 0.5, 0), torn.upright,
		)}"
		for index, (ring, torn) in enumerate((ring, torn) for ring, torns in enumerate(RINGS) for torn in torns)
	))
	tears: list[tuple[int, int]] = [(ring, tear_tick(ring)) for ring in range(len(RINGS))]
	return [
		*downfall_events(),
		(SEAT_TICK + 1, f"function {path}/plant"),
		*(event for ring in range(len(RINGS)) for event in write_rise(path, ring)),
		*write_fall(path),
		(IMPLODE_TICK, f"kill {stage_entity('torn')}"),
		*write_blast(path),
		*cue_events(
			*(Cue(tick=tick, sound="entity.zombie.break_wooden_door", volume=0.16 + 0.05 * ring, pitch=0.55 + 0.05 * ring) for ring, tick in tears),
			*(Cue(tick=tick, sound="block.deepslate_bricks.break", volume=0.9, pitch=0.5) for _, tick in tears),
			*(Cue(tick=tick, sound="block.respawn_anchor.ambient", volume=0.7, pitch=0.6) for tick in (ORBIT_TICK + 16, CONVERGE_TICK)),
			Cue(tick=ORBIT_TICK + 16, sound="block.beacon.activate", volume=0.7, pitch=0.6),
			Cue(tick=IMPACT_TICK + 2, sound="entity.warden.sonic_boom", volume=0.4, pitch=0.8),
			*(Cue(tick=IMPACT_TICK + delay, sound="block.stone.break", volume=0.6, pitch=0.6) for delay in (30, 36, 41, 45)),
		),
	]


COLLAPSE: Opening = Opening(
	shots=(WITHDRAW, CLIMB), events=collapse_events,
	light=f"const float PACES[] = float[]({', '.join(map(str, PACES))});{TORN_LIGHT}", lens=BENT_LENS, paint=DISC_PAINT, after=JETS_AFTER,
)

