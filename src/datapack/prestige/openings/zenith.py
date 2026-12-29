""" The zenith: seen from straight above, what the hero owns turns around the kiosk and closes in at each heartbeat. Seen from below, they leave through its eye. """
# Imports
import math

from stewbeet import Mem

from ...utils.camera import Point
from ...utils.easing import ease_in, ease_in_out, overshoot
from ...utils.rotation import Quaternion
from ..definitions import BEAT_TICKS, CONVERGE_TICK, ORBIT_TICK, REVEAL_TICK, SEAT_TICK, lifted
from ..props import stage_entity
from ..relics import RELICS, RETURN_BENDS, Flight, Pose, lift_off, relic_height, spin
from ..shots import around, first_shot, overhead, second_shot
from .opening import Event, Opening

type Laid = tuple[float, float, float]
""" Size of a relic of the flower, blocks from its middle, and blocks above the spawn. """

# Constants
FLOWER_HEIGHT: float = 5.2
""" Blocks above the spawn the relics turn at, right over the roof of the kiosk. """

CLOSINGS: tuple[float, ...] = (1, 0.88, 0.76, 0.64, 0.53)
""" Width of the flower from the reveal, then from each heartbeat. """

LYING: Quaternion = (0.7071, 0, 0, 0.7071)
""" Rotation of an item that lies flat. """

JOIN_TICK: int = ORBIT_TICK + 26
HEART: float = lifted(JOIN_TICK) + 1.1
""" When the hero comes up level with the flower, which then climbs with them, and how high their middle is then. """

FLOWER_LIGHT: str = """
vec2 lobby_light(vec3 place, float tick) {
    return beats_light(length(place.xz - SPAWN.xz), tick, 1.0, vec2(0.26, 0.46)) * vec2(1.0, 0.55);
}
"""

WHIRL_PAINT: str = f"""
const float FLOWER_HEIGHT = {FLOWER_HEIGHT};
""" + """
// A whirlpool of golden threads on three levels around the flower, stronger at each heartbeat. It climbs with the hero once they are in it.
vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    const float ARMS = 11.0;
    float fast = max(tick - ORBIT_TICK, 0.0);
    float turned = 0.011 * tick + 0.00016 * fast * fast;
    float heart = max(SPAWN.y + FLOWER_HEIGHT, hero_at(0.0, tick).y);
    float force = 0.55 * smoothstep(8.0, 40.0, fast);
    for (int i = 0; i < BEATS.length(); i++) force += 0.14 * smoothstep(0.0, 8.0, tick - BEATS[i].x) + 0.25 * hit(tick - BEATS[i].x, 12.0);

    float light = 0.0;
    for (float i = -1.0; i < 2.0; i++) {
        float along = (heart + 1.4 * i - eye.y) / (abs(ray.y) < 0.001 ? 0.001 : ray.y);
        if (along < 0.0 || along > depth) continue;
        vec2 at = eye.xz + ray.xz * along - SPAWN.xz;
        float away = length(at);
        if (away > 14.0) continue;

        // An arm winds inward and trails behind the turn, and pulses of light run down it to the middle
        float coil = 1.9 * away + ARMS * (atan(at.y, at.x) / 6.2831853 - turned * (1.0 + 0.12 * i));
        vec2 arm = vec2(mod(floor(coil), ARMS), i + 7.0);
        float line = smoothstep(0.15, 0.01, abs(fract(coil) - 0.3 - 0.4 * hash12(arm + 3.0)));
        float pulse = fract(0.21 * away + 0.020 * tick + 0.0002 * fast * fast + hash12(arm));
        light += line * smoothstep(0.25, 0.9, pulse) * smoothstep(1.0, 0.94, pulse) * smoothstep(13.5, 6.0, away) * smoothstep(0.6, 1.7, away);
    }
    return color + mix(Accent, vec3(1.0), 0.25) * light * force * smoothstep(IMPLODE_TICK + 6.0, IMPLODE_TICK - 6.0, tick);
}
"""


# Functions
def soar(_tick: float, part: float) -> tuple[Point, Point]:
	height: float = 7 + 9 * ease_in_out(part)
	return overhead((0, height, 0), drop=height, turn=60 * ease_in_out(part))


def chase(tick: float, part: float) -> tuple[Point, Point]:
	""" Beside the hero in the kiosk, who leaves through the roof into the whirl, then after them through it, under what flies around them, up to their face. """
	risen: float = ease_in_out((part - 0.10) / 0.52)
	feet: float = lifted(tick)
	radius: float = 1.9 - 1.2 * ease_in_out((part - 0.06) / 0.22) + 3.2 * ease_in_out((part - 0.46) / 0.36)
	height: float = 1.4 * (1 - risen) + (feet - 1.1) * risen + 2.7 * ease_in_out((part - 0.62) / 0.26)
	return around(radius=radius, height=height, bearing=-150 * (1 - ease_in_out(part)), target=(0, feet + 1 + 0.4 * risen, 0))


def laid(slot: int, start: Laid, end: Laid, part: float) -> Pose:
	""" A relic part of the way from one place of the flower to another, flat for the camera above it. """
	size, out, level = (here + (there - here) * part for here, there in zip(start, end, strict=True))
	return Pose(size, (out, level - relic_height(slot), 0), LYING)


def flower(slot: int, width: float) -> Laid:
	return 0.7 + 1.3 * width, (2.4 + 1.25 * math.sqrt(slot)) * width, FLOWER_HEIGHT


def closing(index: int) -> Flight:
	""" How a heartbeat closes the flower: too far, then a little back. """
	def closed(slot: int, since: float) -> Pose:
		return laid(slot, flower(slot, CLOSINGS[index]), flower(slot, CLOSINGS[index + 1]), overshoot(since / 17))

	return Flight(f"zenith/close_{index}", (3, 6, 9, 13, 17), closed, bands=RELICS)


def joined(slot: int, since: float) -> Pose:
	""" The flower shrinks around the hero who comes up through it. """
	return laid(slot, flower(slot, CLOSINGS[-1]), (0.5, 0.9 + 0.2 * math.sqrt(slot), HEART), ease_in_out(since / 20))


def swallowed(slot: int, since: float) -> Pose:
	return laid(slot, (0.5, 0.9 + 0.2 * math.sqrt(slot), HEART), (0.05, 0, HEART), ease_in(since / RETURN_BENDS[-1]))


def zenith_events() -> list[Event]:
	relics: str = stage_entity("relic")
	anchored: str = f"{Mem.ctx.project_id}.prestige.anchored"
	look: str = f"execute as {stage_entity('body')} at @s run rotate @s"
	opened: Flight = Flight("zenith/open", (14,), lambda slot, _: laid(slot, flower(slot, 1), flower(slot, 1), 1), bands=RELICS)
	join: Flight = Flight("zenith/join", (5, 10, 15, 20), joined, bands=RELICS)
	swallow: Flight = Flight("zenith/swallow", RETURN_BENDS, swallowed, bands=RELICS)
	closings: list[tuple[int, Flight]] = [(tick, closing(index)) for index, tick in enumerate(BEAT_TICKS)]
	for flight in (opened, *(flight for _, flight in closings), join, swallow):
		flight.write()

	return [
		(SEAT_TICK + 1, f"tag {relics} add {anchored}"),
		*opened.events(REVEAL_TICK - 4),
		*(event for tick, flight in closings for event in flight.events(tick)),
		*((tick, spin(3 + 1.5 * index)) for index, tick in enumerate((REVEAL_TICK - 4, *BEAT_TICKS))),
		(ORBIT_TICK, lift_off()),
		(ORBIT_TICK, f"{look} 180 -84"),
		(JOIN_TICK, f"tag {relics} remove {anchored}"),
		*join.events(JOIN_TICK),
		(JOIN_TICK, spin(13)),
		(range(CONVERGE_TICK - 14, CONVERGE_TICK + 24), f"{look} ~ ~2.1"),
		*swallow.events(CONVERGE_TICK),
		(CONVERGE_TICK, spin(18)),
	]


ZENITH: Opening = Opening(shots=(first_shot(soar), second_shot(chase)), events=zenith_events, light=FLOWER_LIGHT, paint=WHIRL_PAINT)

