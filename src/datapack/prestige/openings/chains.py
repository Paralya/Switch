""" The chains: four of them hold the hero to the pillars of the kiosk. Each heartbeat breaks one, what is left falls from their hands, and they shoot up. """
# Imports
import math

from stewbeet import Mem, write_function

from ...utils.camera import Point
from ...utils.easing import ease_in_out
from ...utils.rotation import Quaternion, rotated
from ...utils.score import Cue
from ..definitions import BEAT_TICKS, CONVERGE_TICK, GROUPS, HERO_GAP, IMPLODE_TICK, ORBIT_TICK, SEAT_TICK, SPAWN, lifted, row
from ..props import floats, stage_entity, viewers
from ..relics import climb_events, leap
from ..shots import around, first_shot, second_shot
from ..soundtrack import cue_events
from .opening import Event, Opening

# Constants
LEAP: float = 8.6
""" Blocks above the spawn the hero takes off from, high enough for the camera under them to see over the roof. """

CORNERS: tuple[tuple[int, int], ...] = ((1, 1), (-1, 1), (1, -1), (-1, -1))
""" East and south sides of the pillar each chain holds to, in the order they break: the two behind the hero, then the two near the camera.
In a group, the first hero holds the two of the west and the last one the two of the east, and a link ties each hero to the next. """

LINKS: int = 2
CHAIN_WIDTH: float = 1.6
""" Displays in each half of a chain, and how thick it is next to the block. """

DOWN: Quaternion = (0, 0, 0, 1)
SIDEWAYS: Quaternion = (0, 0, 0.7071, 0.7071)
""" Rotations of a chain that hangs, and of one that goes east. """

HEAT_TICKS: int = 11
""" How long before it breaks a chain turns red. """

DROP_TICK: int = BEAT_TICKS[-1] + 6
DROP_TICKS: int = 5
DROP: float = 0.72
""" When what is left of the chains slips off the hands, how long it falls, and how many blocks down to the floor. """

SPARK_LIGHT: str = f"""
const vec3 BREAKS[] = vec3[]({", ".join(f"vec3({SPAWN[0] + 1.4 * x}, {SPAWN[1] + 1.75}, {SPAWN[2] + 1.25 * z})" for x, z in CORNERS)});
""" + """
// The kiosk alone comes out of the dark, then a little more on each heartbeat. A chain that breaks lights it for a moment.
vec2 lobby_light(vec3 place, float tick) {
    float spread = length(place.xz - SPAWN.xz);
    vec2 light = beats_light(spread, tick, tick < ORBIT_TICK ? 0.3 : 1.0, vec2(0.17));
    light.x = max(light.x, 0.38 * smoothstep(8.0, 3.0, spread) * smoothstep(REVEAL_TICK, BEATS[0].x, tick));
    for (int i = 0; i < BREAKS.length(); i++) light.x += 1.6 * hit(tick - BEATS[i].x, 8.0) / (1.0 + dot(place - BREAKS[i], place - BREAKS[i]) * 0.25);
    return vec2(min(light.x, 1.8), 0.6 * light.y);
}
"""

KICK_LENS: str = """
// The picture jumps toward the hero when a chain breaks.
vec2 lens(vec2 p, float tick) {
    float kick = 0.0;
    for (int i = 0; i < BEATS.length(); i++) kick += hit(tick - BEATS[i].x, 9.0);
    return p * (1.0 - 0.07 * kick) + 0.010 * kick * vec2(sin(tick * 4.3), cos(tick * 5.7));
}
"""

SPARK_PAINT: str = """
// Threads of light left behind by the air the hero shoots through, on three cylinders around the camera.
float wind(vec3 way, float far, float tick) {
    float light = 0.0;
    float wide = max(length(way.xz), 0.05);
    for (float i = 0.0; i < 3.0; i++) {
        float radius = 3.4 * pow(1.9, i);
        if (radius > far * wide) break;
        float column = atan(way.x, way.z) * (9.0 + 6.0 * i);
        vec2 cell = vec2(floor(column), i);
        float fall = fract((eye.y + way.y / wide * radius) * 0.034 + tick * (0.030 + 0.018 * hash12(cell)) + hash12(cell + 5.0));
        float thin = smoothstep(0.034, 0.0, abs(fract(column) - 0.15 - 0.7 * hash12(cell + 9.0)));
        light += thin * smoothstep(0.55, 0.80, fall) * smoothstep(1.0, 0.86, fall) * (0.9 - 0.2 * i);
    }
    return light;
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    if (tick >= ORBIT_TICK) {
        float speed = smoothstep(ORBIT_TICK, ORBIT_TICK + 12.0, tick) * smoothstep(IMPLODE_TICK + 4.0, CONVERGE_TICK + 8.0, tick);
        return color + mix(Accent, vec3(1.0), 0.45) * wind(normalize(ray), depth * length(ray), tick) * speed;
    }
    for (int i = 0; i < BREAKS.length(); i++) {
        vec3 spark = seen_at(BREAKS[i]);
        vec2 gap = p - spark.xy;
        color += vec3(1.0, 0.80, 0.52) * hit(tick - BEATS[i].x, 7.0) * 0.010 / (dot(gap, gap) + 0.012) * step(spark.z, depth + 1.0);
    }
    return color;
}
"""


# Functions
def strain(_tick: float, part: float) -> tuple[Point, Point]:
	""" In front of the kiosk, sliding across and closer, the four chains in the picture. """
	eased: float = ease_in_out(part)
	return around(radius=5.5 - 1.5 * eased, height=2.8 - 1.2 * eased, bearing=-26 + 52 * eased, target=(0, 1.25 + 0.2 * eased, 0))


def from_below(tick: float, part: float) -> tuple[Point, Point]:
	""" Under the hero as they shoot up, turning around them, then up to their face. """
	eased: float = 1 - (1 - part) ** 2
	tilt: float = math.radians(57 * (1 - ease_in_out(part)) - 7)
	radius: float = 5.6 - 1.9 * eased
	face: float = LEAP + lifted(tick) + 1.3
	return around(radius=radius * math.cos(tilt), height=face - radius * math.sin(tilt), bearing=66 * (1 - eased), target=(0, face, 0))


def hanging_to(way: Point) -> Quaternion:
	""" The shortest rotation that takes down to a direction of length 1.

	>>> hanging_to((0, -1, 0)) == DOWN, hanging_to((1, 0, 0)) == SIDEWAYS
	(True, True)
	"""
	x, y, z = way
	size: float = math.sqrt((1 - y) ** 2 + x * x + z * z)
	return (round(-z / size, 4) + 0.0, 0, round(x / size, 4) + 0.0, round((1 - y) / size, 4))


def link_pose(turned: Quaternion, link: int, length: float, drop: float = 0) -> str:
	""" NBT of the transformation of a link, `length` blocks long, of a chain that starts `drop` blocks under its display. """
	east, up, south = rotated((-CHAIN_WIDTH / 2, -(link + 1) * length, -CHAIN_WIDTH / 2), turned)
	place: Point = (east, up - drop, south)
	return f"{{left_rotation:{floats(turned)},right_rotation:[0f,0f,0f,1f],scale:{floats((CHAIN_WIDTH, length, CHAIN_WIDTH))},translation:{floats(place)}}}"


def link_nbt(tags: list[str], pose: str) -> str:
	""" NBT of a link of iron chain, taut in its first pose. """
	names: str = ",".join(f'"{Mem.ctx.project_id}.prestige.{tag}"' for tag in ("stage", *tags))
	return (
		f'{{Tags:[{names}],width:8f,height:8f,teleport_duration:2,brightness:{{sky:15,block:15}},block_state:"iron_chain",transformation:{pose}}}'
	)


def write_chain(path: str, index: int, heroes: int) -> None:
	""" Write what a chain does in a group: hangs taut, breaks in two halves that swing down from the pillar and from a hero, stops, and drops off the hero. """
	ns: str = Mem.ctx.project_id
	east, south = CORNERS[index]
	pillar: Point = (2.45 * east, 2.7, 2.45 * south)
	wrist: Point = ((row(heroes)[-1] + 0.38 - 0.05 * south) * east, 0.8, 0.1 * south)
	reach: float = math.dist(pillar, wrist)
	x, y, z = ((there - here) / reach for here, there in zip(pillar, wrist, strict=True))
	length: float = reach / 2 / LINKS
	fallen: Quaternion = hanging_to((-0.42 * x, -math.sqrt(1 - 0.42**2 * (x * x + z * z)), -0.42 * z))

	summons: list[str] = []
	falls: list[str] = []
	settles: list[str] = []
	drops: list[str] = []
	for half, place, way, left in (("pillar", pillar, (x, y, z), length), ("wrist", wrist, (-x, -y, -z), 0.45 * length)):
		for link in range(LINKS):
			tag: str = f"{half}_{index}_{link}"
			swing: str = f"data merge entity @e[type=block_display,tag={ns}.prestige.{tag},distance=..8,limit=1] {{start_interpolation:-1,interpolation_duration"
			summons.append(
				f"summon block_display {' '.join(f'~{offset:.3f}' for offset in place)} "
				f"{link_nbt([f'chain_{index}', tag], link_pose(hanging_to(way), link, length))}"
			)
			falls.append(f"{swing}:6,transformation:{link_pose(fallen, link, left)}}}")
			settles.append(f"{swing}:7,transformation:{link_pose(DOWN, link, left)}}}")
			if half == "wrist":
				lying: Quaternion = hanging_to((0.8 * east, 0, -0.6))
				drops.append(f"{swing}:{DROP_TICKS},transformation:{link_pose(lying, link, left, DROP)}}}")

	for name, lines in (("hold", summons), ("fall", falls), ("settle", settles), ("drop", drops)):
		write_function(f"{path}/{name}_{index}/{heroes}", "\n".join(lines))
		write_function(f"{path}/{name}_{index}", f"execute if score #heroes {ns}.data matches {heroes} run function {path}/{name}_{index}/{heroes}")


def chain_events(path: str, index: int) -> list[Event]:
	""" Write the functions of a chain, and return when they run: it holds, turns red, breaks on its heartbeat, then what is left of it drops. """
	ns: str = Mem.ctx.project_id
	east, south = CORNERS[index]
	for heroes in GROUPS:
		write_chain(path, index, heroes)

	links: str = f"execute as @e[type=block_display,tag={ns}.prestige.chain_{index},distance=..8] run data modify entity @s block_state set value"
	at: str = " ".join(f"~{offset:.2f}" for offset in (1.4 * east, 1.75, 1.25 * south))
	write_function(f"{path}/fall_{index}", f"""
{links} "iron_chain"
particle block{{block_state:"iron_chain"}} {at} 0.2 0.2 0.2 0.2 50 force {viewers()}
particle electric_spark {at} 0.15 0.15 0.15 1.1 40 force {viewers()}
particle lava {at} 0.1 0.1 0.1 0 6 force {viewers()}
""")

	beat: int = BEAT_TICKS[index]
	return [
		(SEAT_TICK + 1, f"function {path}/hold_{index}"),
		(beat - HEAT_TICKS, f'{links} "copper_chain"'),
		(range(beat - HEAT_TICKS, beat), f"particle small_flame {at} 0.5 0.35 0.5 0.01 2 force {viewers()}"),
		(beat, f"function {path}/fall_{index}"),
		*([(beat + 6, f"function {path}/settle_{index}")] if beat + 6 < DROP_TICK else []),
		(DROP_TICK, f"function {path}/drop_{index}"),
	]


def chains_events() -> list[Event]:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/stage/chains"
	body: str = stage_entity("body")
	turn: str = f"execute as {body} at @s run rotate @s"
	events: list[Event] = [event for index in range(len(CORNERS)) for event in chain_events(path, index)]

	# /tie (in a group): a link between the hands of two neighbours
	write_function(f"{path}/tie", "\n".join(
		f"execute if score #heroes {ns}.data matches {heroes} "
		f"run summon block_display ~{east + 0.38:.2f} ~0.8 ~ {link_nbt(['tie'], link_pose(SIDEWAYS, 0, HERO_GAP - 0.76))}"
		for heroes in GROUPS for east in row(heroes)[:-1]
	))
	dropped: str = f"start_interpolation:-1,interpolation_duration:{DROP_TICKS},transformation:{link_pose(SIDEWAYS, 0, HERO_GAP - 0.76, DROP)}"
	return [
		*events,
		(SEAT_TICK + 1, f"function {path}/tie"),
		(DROP_TICK, f"execute as @e[type=block_display,tag={ns}.prestige.tie] run data merge entity @s {{{dropped}}}"),

		# The heroes stand up as the chains break, and jerk each time
		(SEAT_TICK + 1, f'execute as {body} run data merge entity @s {{pose:"crouching"}}'),
		(SEAT_TICK + 1, f"{turn} 180 30"),
		*((tick, f"{turn} {180 + side} {pitch}") for tick, side, pitch in zip(BEAT_TICKS, (14, -16, 18, 0), (18, 6, -4, -38), strict=True)),
		(BEAT_TICKS[2], f'execute as {body} run data merge entity @s {{pose:"standing"}}'),

		(ORBIT_TICK, f"kill @e[type=block_display,tag={ns}.prestige.stage]"),
		(ORBIT_TICK, leap(LEAP)),
		*climb_events(),
		(ORBIT_TICK, f"{turn} 180 -46"),
		(range(CONVERGE_TICK - 14, IMPLODE_TICK), f"{turn} ~ ~1"),
		*cue_events(
			Cue(tick=SEAT_TICK + 14, sound="block.chain.place", pitch=0.6),
			*(Cue(tick=tick - HEAT_TICKS, sound="block.chain.step", volume=0.9, pitch=0.6) for tick in BEAT_TICKS),
			*(Cue(tick=tick, sound="block.chain.break", pitch=0.7 + 0.08 * index) for index, tick in enumerate(BEAT_TICKS)),
			*(Cue(tick=tick, sound="entity.item.break", volume=0.9, pitch=0.7 + 0.08 * index) for index, tick in enumerate(BEAT_TICKS)),
			*(Cue(tick=tick, sound="block.anvil.land", volume=0.35, pitch=1.3 + 0.12 * index) for index, tick in enumerate(BEAT_TICKS)),
			Cue(tick=DROP_TICK + DROP_TICKS - 1, sound="block.chain.fall", pitch=0.7),
			Cue(tick=DROP_TICK + DROP_TICKS - 1, sound="block.chain.break", volume=0.7, pitch=0.5),
			Cue(tick=ORBIT_TICK, sound="entity.wind_charge.wind_burst", volume=0.8, pitch=0.8),
		),
	]


CHAINS: Opening = Opening(
	shots=(first_shot(strain), second_shot(from_below)), events=chains_events, light=SPARK_LIGHT, lens=KICK_LENS, paint=SPARK_PAINT, drained=False,
)

