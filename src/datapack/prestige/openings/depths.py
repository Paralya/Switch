""" The depths: the lobby lies under water, what the hero owns sinks away from them, and they swim up to the surface, which the impact bursts. """
# Imports
import math

from stewbeet import Mem, write_function

from ...utils.camera import Point
from ...utils.easing import ease_in_out
from ...utils.score import Cue
from ..definitions import BEAT_TICKS, GROUPS, IMPACT_TICK, IMPLODE_TICK, LIFT_HEIGHT, ORBIT_TICK, REVEAL_TICK, SEAT_TICK, SPAWN
from ..props import hero_body, share, stage_entity, viewers
from ..relics import THROW_BENDS, Flight, Pose, leap, spin, tumbled
from ..shots import around, first_shot, second_shot
from ..soundtrack import cue_events
from ..stage import LIT_AIR
from .opening import Event, Opening
from .shared_glsl import MOTES_GLSL
from .water_glsl import SPLASH_AFTER, WATER_PAINT, WET_LENS

# Constants
WATER_LAYER: tuple[tuple[int, int], ...] = ((10, 2), (9, 4), (8, 6), (7, 7), (6, 8), (4, 9), (2, 10))
""" Half widths, in x and in z, of the boxes that make a round layer of water. """

WATER_FLOOR: int = 5
WATER_TOP: int = 26
""" First and last blocks of the water above the spawn, over the roof. The cameras stay inside: seen from there, the whole lobby is under water. """

HUNG: float = 8.5
SINK: float = 0.018
""" Blocks above the spawn the hero hangs at, and how much they sink at each tick until the cut. """

DIVE: float = 7
SWIM_RADIUS: float = 6
SWIM_START: float = 15
SWIM_TURN: float = 1.72
""" The hero swims up from DIVE blocks above the spawn, along an arc around it: from which angle, east being 0 and south 90, and by how much each tick.
The arms of a mannequin follow what it crosses along the ground, here 0.18 block a tick. """

STROKES: tuple[tuple[int, float], ...] = ((30, 0.13), (30, 0.21), (28, 0.30))
RISE: tuple[float, float] = (0.09, 0.001333)
""" For how long the hero rises by how many blocks a tick, then the same climb as a polynomial. """

SWIM_PITCH: tuple[float, float] = (-34, -0.32)
""" Where the swimmer looks at first, and by how much their head goes up at each tick. """

FILE: float = 18
""" Degrees between two heroes of a group, who swim one behind the other. """

DRY_TICK: int = IMPACT_TICK + 100
""" The last drop has dried on the screen. """

SWIM_GLSL: str = MOTES_GLSL + f"""
const float SURFACE = {SPAWN[1] + WATER_TOP + 0.9};
const float DRY_TICK = {DRY_TICK}.0;
const vec3 SUN = vec3(0.55, 0.95, 1.0);

// Where the middle of the heroes is in the water: hanging, then on their way up.
vec3 swimmer(float tick) {{
    float since = tick - ENTITY_LAG - ORBIT_TICK;
    if (since < 0.0) return SPAWN + vec3(0.0, {HUNG} - {SINK} * (tick - REVEAL_TICK) + 0.9, 0.0);
    float angle = radians({float(SWIM_START)} + {SWIM_TURN} * since);
    float height = {float(DIVE)} + {RISE[0]} * since + {RISE[1]} * since * since;
    return SPAWN + vec3({float(SWIM_RADIUS)} * cos(angle), height + 0.9, {float(SWIM_RADIUS)} * sin(angle));
}}
"""

SUNKEN_LIGHT: str = SWIM_GLSL + """
const vec2 PACES = vec2(0.17, 0.13);

// Each heartbeat goes through the water like the call of a whale, and leaves a little more of the sunken lobby to be seen.
vec2 lobby_light(vec3 place, float tick) {
    vec2 light = beats_light(from_row(place, tick < ORBIT_TICK ? swimmer(tick) : SPAWN), tick, 0.42, PACES);
    return vec2(light.x, 0.5 * light.y);
}

// The sphere of a heartbeat, where the ray of a pixel goes past it: how far that is from its edge, in blocks, and how much is left of the wave.
vec2 call(int beat, vec3 way, float tick) {
    vec3 off = swimmer(tick) - eye;
    float along = dot(off, way);
    vec2 gone = wave_of(beat, mix(PACES.x, PACES.y, float(beat) / 3.0), tick);
    return vec2(sqrt(max(dot(off, off) - along * along, 0.0)) - gone.x, gone.y * smoothstep(0.5, 1.6, gone.x));
}
"""


# Functions
def drift(tick: float, part: float) -> tuple[Point, Point]:
	""" Around the hero who hangs in the water, coming closer, down to their face. """
	eased: float = ease_in_out(part)
	face: float = HUNG - SINK * (tick - REVEAL_TICK) + 1.3
	return around(radius=6.2 - 2.8 * eased, height=face + 2.4 - 2.7 * eased, bearing=62 - 62 * eased, target=(0, face - 0.4 + 0.3 * eased, 0))


def overtaken(tick: float, _part: float) -> tuple[Point, Point]:
	""" Ahead of the swimmer, who comes out of the deep at the camera, goes past it, and leaves it under them, in front of the light they swim to. """
	since: float = max(tick - ORBIT_TICK, 0)
	height: float = DIVE + RISE[0] * since + RISE[1] * since**2
	angle: float = math.radians(SWIM_START + SWIM_TURN * since)
	east, south = math.cos(angle), math.sin(angle)

	ahead: float = 3.8 - 6.4 * ease_in_out(since / 70)
	inner: float = SWIM_RADIUS - 0.6 - 1.4 * math.sin(math.pi * min(since / 76, 1))
	return (
		(inner * east - ahead * south, height + 1.6 - 4.2 * ease_in_out((since - 6) / 66), inner * south + ahead * east),
		(SWIM_RADIUS * east, height + 0.7 + 0.12 * math.sin(since * 0.23), SWIM_RADIUS * south),
	)


def adrift(band: int, since: float) -> Pose:
	""" Thrown out of the hero and slowed down by the water, then sinking as it sways, the heaviest first. """
	quick, heavy = share(band, 0.618), share(band, 0.382)
	slowed: float = 1 - math.exp(-since / 8)
	fall: float = 0.09 + 0.12 * heavy
	thrown: float = 0.10 + 0.14 * share(band, 0.755)
	place: Point = (
		0.25 + (0.9 + 1.4 * quick) * slowed,
		(thrown + fall) * 10 * (1 - math.exp(-since / 10)) - fall * since,
		0.45 * slowed * math.sin(since * (0.09 + 0.05 * quick) + 6.3 * heavy),
	)
	return Pose((0.34 + 0.16 * quick) * min(since / 4, 1), place, tumbled(band, since))


def swim_starts() -> str:
	""" Commands that place the heroes of a group one behind the other, each one looking along the arc they swim. """
	ns: str = Mem.ctx.project_id
	lines: list[str] = []
	for heroes in GROUPS:
		for index in range(heroes):
			angle: float = SWIM_START + (index - (heroes - 1) / 2) * FILE
			x, z = (SWIM_RADIUS * turn(math.radians(angle)) for turn in (math.cos, math.sin))
			lines.append(f"execute if score #heroes {ns}.data matches {heroes} run tp {hero_body(index + 1)} ~{x:.3f} ~{DIVE} ~{z:.3f} {angle:g} {SWIM_PITCH[0]}")
	return "\n".join(lines)


def depths_events() -> list[Event]:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/stage/depths"
	body: str = stage_entity("body")
	boxes: list[str] = [f"~{-x} ~{WATER_FLOOR} ~{-z} ~{x} ~{WATER_TOP} ~{z}" for x, z in WATER_LAYER]

	# /flood and /drain: lights full of water, for the swimmers to be seen. No neighbour is told of a strict change, so that it never flows
	lit_water: str = "light[level=15,waterlogged=true]"
	write_function(f"{path}/flood", "\n".join([
		*(f"fill {box} {lit_water} replace air strict" for box in boxes),
		f"fill {LIT_AIR} {lit_water} replace light strict",
		leap(HUNG),
		f"execute as {body} at @s run rotate @s 180 32",
		spin(1),
	]))
	write_function(f"{path}/drain", "\n".join([
		f"fill {LIT_AIR} light replace {lit_water} strict",
		*(f"fill {box} air replace {lit_water} strict" for box in boxes),
	]))
	sinking: Flight = Flight("depths/adrift", THROW_BENDS, adrift)
	sinking.write()
	write_function(f"{path}/swim", f"""
execute as {body} run data merge entity @s {{pose:"swimming"}}
{swim_starts()}
""")

	starts: list[int] = [ORBIT_TICK + sum(ticks for ticks, _ in STROKES[:index]) for index in range(len(STROKES))]
	swims: range = range(ORBIT_TICK, starts[-1] + STROKES[-1][0])
	stride: float = 2 * SWIM_RADIUS * math.sin(math.radians(SWIM_TURN / 2))
	return [
		(SEAT_TICK + 1, f"function {path}/flood"),
		(range(REVEAL_TICK, ORBIT_TICK), f"execute as {body} at @s run tp @s ~ ~{-SINK} ~"),
		(range(REVEAL_TICK, ORBIT_TICK), f"execute at {body} run particle bubble ~ ~1.6 ~ 0.2 0.3 0.2 0.02 2 force {viewers()}"),
		(BEAT_TICKS[1], f"execute at {body} run particle bubble ~ ~1 ~ 0.3 0.5 0.3 0.45 90 force {viewers()}"),
		*sinking.events(BEAT_TICKS[1]),
		(range(BEAT_TICKS[2], BEAT_TICKS[2] + 16), f"execute as {body} at @s run rotate @s ~ ~-4"),
		(ORBIT_TICK, f"function {path}/swim"),
		(swims, f"execute as {body} at @s run rotate @s ~{SWIM_TURN} ~{SWIM_PITCH[1]}"),
		*(
			(range(start, start + ticks), f"execute as {body} at @s rotated ~ 0 run tp @s ^ ^{rise} ^{stride:.4f}")
			for start, (ticks, rise) in zip(starts, STROKES, strict=True)
		),
		(range(ORBIT_TICK, IMPLODE_TICK), f"execute at {body} run particle bubble ~ ~0.2 ~ 0.15 0.15 0.15 0.05 5 force {viewers()}"),
		(IMPACT_TICK - 5, f"function {path}/drain"),
		(IMPACT_TICK - 5, f'execute as {body} run data merge entity @s {{pose:"standing"}}'),
		(IMPACT_TICK, f"execute positioned ~ ~{LIFT_HEIGHT:g} ~ run particle splash ~ ~1 ~ 2.5 1 2.5 1 400 force {viewers()}"),
		(range(IMPACT_TICK, IMPACT_TICK + 50), f"execute positioned ~ ~{LIFT_HEIGHT:g} ~ run particle falling_water ~ ~5 ~ 7 2 4 0 12 force {viewers()}"),
		*cue_events(
			Cue(tick=REVEAL_TICK - 6, sound="ambient.underwater.enter", volume=0.8),
			Cue(tick=REVEAL_TICK, sound="ambient.underwater.loop", volume=0.9),
			*(Cue(tick=tick, sound="block.bubble_column.upwards_ambient", volume=0.8, pitch=0.8 + 0.1 * index) for index, tick in enumerate(BEAT_TICKS)),
			Cue(tick=BEAT_TICKS[2], sound="ambient.underwater.loop.additions.rare", volume=0.7),
			*(Cue(tick=tick, sound="entity.player.swim", volume=0.6, pitch=0.9) for tick in range(ORBIT_TICK + 4, IMPLODE_TICK, 13)),
			Cue(tick=IMPLODE_TICK, sound="ambient.underwater.exit", volume=0.9),
			Cue(tick=IMPACT_TICK, sound="entity.player.splash.high_speed", pitch=0.7),
			*(Cue(tick=IMPACT_TICK + delay, sound="entity.generic.splash", pitch=pitch) for delay, pitch in ((3, 0.6), (15, 0.5), (22, 0.7))),
			*(Cue(tick=IMPACT_TICK + delay, sound="block.water.ambient", pitch=0.9) for delay in (6, 40, 74)),
			*(Cue(tick=IMPACT_TICK + delay, sound="weather.rain", volume=0.25, pitch=1.2) for delay in (12, 34)),
		),
	]


DEPTHS: Opening = Opening(
	shots=(first_shot(drift), second_shot(overtaken)), events=depths_events,
	light=SUNKEN_LIGHT, lens=WET_LENS, paint=WATER_PAINT, after=SPLASH_AFTER, drained=False,
)

