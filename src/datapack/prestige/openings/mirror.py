""" The mirror: the hero is torn in two halves that slam back together, then what they own pushes them up to their reflection, until both make one. """
# Imports
import math

from stewbeet import Mem, write_function

from ...utils.camera import Point
from ...utils.easing import ease_in_out
from ...utils.score import Cue, note_pitch
from ..definitions import BEAT_TICKS, CONVERGE_TICK, IMPLODE_TICK, ORBIT_TICK, REVEAL_TICK, SEAT_TICK, lifted
from ..props import share, stage_entity
from ..relics import (
	RELICS,
	RETURN_BENDS,
	Flight,
	Pose,
	drawn_in,
	floated,
	leap,
	lift_off,
	quickening_events,
	relic_height,
	spin,
	tumbled,
)
from ..shots import around, first_shot, second_shot
from ..soundtrack import cue_events
from .mirror_glsl import SEAM_PAINT, TORN_LENS
from .opening import Event, Opening

# Constants
LEAP: float = 7
""" Blocks above the spawn the weightless hero floats at, over the roof. """

DRIFT: float = 0.012
""" Blocks they float up at each tick, until the cut. """

SLAM_TICKS: float = 2.2
""" How long the halves take to come together, for them to hit each other on the heartbeat, along with the sound of glass. """

REACH: float = 1.95
TOUCH_TICK: int = ORBIT_TICK + 56
""" Blocks from the feet of the hero to their raised hands, and when these touch the ones of their reflection. They then go through the mirror. """

MIRROR_LIGHT: str = f"""
const vec3 ROSE = vec3(1.0, 0.25, 0.37);
const float LEAP = {LEAP:.1f};
const float DRIFT = {DRIFT};
const float SLAM_TICKS = {SLAM_TICKS};
const float TOUCH_TICK = {TOUCH_TICK}.0;
""" + """
// Where the middle of the heroes is: weightless until the cut, then on their way up.
vec3 floater(float tick) {
    return tick < ORBIT_TICK ? SPAWN + vec3(0.0, LEAP + DRIFT * (tick - REVEAL_TICK) + 1.0, 0.0) : hero_at(LEAP, tick);
}

vec2 lobby_light(vec3 place, float tick) {
    vec2 light = beats_light(length(place.xz - SPAWN.xz), tick, tick < ORBIT_TICK ? 0.5 : 1.0, vec2(0.30));
    float close = 1.0 - smoothstep(1.4, 2.4, from_row(place, floater(tick)));
    return vec2(max(light.x, close * smoothstep(REVEAL_TICK, REVEAL_TICK + 8.0, tick)), 0.35 * light.y);
}
"""


# Functions
def circle(tick: float, part: float) -> tuple[Point, Point]:
	""" Around the hero, from their profile to their face, always aimed at the middle of them, which the tear goes through from any side. """
	eased: float = ease_in_out(part)
	face: float = LEAP + DRIFT * (tick - REVEAL_TICK) + 1.35
	return around(radius=2.5 + 2.2 * eased, height=face + 1.2 - 1.6 * eased, bearing=-112 * (1 - eased), target=(0, face - 0.15 - 0.25 * eased, 0))


def level_with_mirror(tick: float, part: float) -> tuple[Point, Point]:
	""" Level with the mirror, which comes down to the hero as they rise: its two sides meet in the middle of the picture. """
	eased: float = ease_in_out(part)
	nearing: float = ease_in_out((tick - ORBIT_TICK) / (TOUCH_TICK - ORBIT_TICK))
	through: float = min(max((tick - TOUCH_TICK - 5) / (IMPLODE_TICK - TOUCH_TICK - 5), 0), 1)
	mirror: float = LEAP + lifted(tick) + 3.4 - (3.4 - REACH) * nearing - REACH * through
	return around(radius=4.8 - 1.3 * eased, height=mirror, bearing=58 * (1 - eased), target=(0, mirror, 0))


def scattered(band: int, since: float) -> Pose:
	""" Out of the weightless hero, and never quite stopped, short of the camera. """
	out: float = 0.3 + (0.8 + 0.6 * share(band, 0.618)) * (1 - math.exp(-since / 9)) + 0.003 * since
	up: float = 2.2 * (share(band, 0.382) - 0.5) * (1 - math.exp(-since / 12))
	return Pose((0.24 + 0.12 * share(band, 0.27)) * min(since / 3, 1), (out, up + floated(band, since), 0), tumbled(band, 0.6 * since))


def pushing(slot: int) -> Pose:
	""" A relic of the raft that carries the hero on their feet. """
	return Pose(0.36, (0.1 + 0.95 * share(slot, 0.618), 0.35 * share(slot, 0.382) - 0.75 - relic_height(slot), 0))


def mirror_events() -> list[Event]:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/stage/mirror"
	body: str = stage_entity("body")
	scatter: Flight = Flight("mirror/scatter", (2, 4, 7, 10, 14, 19, 26, 38), scattered)
	push: Flight = Flight("mirror/push", (2,), lambda slot, _: pushing(slot), bands=RELICS)
	fold: Flight = Flight("mirror/fold", RETURN_BENDS, lambda slot, since: drawn_in(pushing(slot), since), bands=RELICS)
	for flight in (scatter, push, fold):
		flight.write()

	# /rise: a loaded crossbow nobody sees makes a mannequin hold both arms out where it looks
	write_function(f"{path}/rise", f"""
execute positioned ~ ~{LEAP:g} ~ run function {ns}:prestige/stage/line_up
execute as {body} at @s run rotate @s 180 -64
item replace entity {body} weapon.mainhand with crossbow[charged_projectiles=[{{id:"minecraft:arrow"}}],item_model="minecraft:air"]
{spin(8)}
{lift_off()}
""")
	return [
		(SEAT_TICK + 1, leap(LEAP)),
		(range(REVEAL_TICK, ORBIT_TICK), f"execute as {body} at @s run tp @s ~ ~{DRIFT} ~"),
		*scatter.events(BEAT_TICKS[2]),
		(BEAT_TICKS[2], spin(2)),
		(ORBIT_TICK, f"function {path}/rise"),
		*push.events(ORBIT_TICK),
		(range(ORBIT_TICK + 4, ORBIT_TICK + 24), f"execute as {body} at @s run rotate @s ~ ~-1.2"),
		*fold.events(CONVERGE_TICK),
		*quickening_events(),
		*cue_events(
			*(Cue(tick=tick, sound="block.amethyst_block.resonate", volume=0.8, pitch=0.8 + 0.15 * index) for index, tick in enumerate(BEAT_TICKS)),
			*(Cue(tick=tick, sound="block.glass.break", volume=0.6 + 0.1 * index, pitch=0.6 + 0.12 * index) for index, tick in enumerate(BEAT_TICKS)),
			Cue(tick=BEAT_TICKS[-1], sound="block.beacon.activate", volume=0.8, pitch=1.5),
			Cue(tick=BEAT_TICKS[-1] + 2, sound="block.note_block.chime", volume=0.9, pitch=note_pitch("chime", "A6")),
			Cue(tick=ORBIT_TICK, sound="entity.breeze.wind_burst", volume=0.8, pitch=0.7),
			Cue(tick=TOUCH_TICK, sound="block.amethyst_cluster.break", pitch=0.8),
			Cue(tick=TOUCH_TICK, sound="block.beacon.power_select", volume=0.8, pitch=0.8),
		),
	]


MIRROR: Opening = Opening(
	shots=(first_shot(circle), second_shot(level_with_mirror)), events=mirror_events,
	light=MIRROR_LIGHT, lens=TORN_LENS, paint=SEAM_PAINT, drained=False,
)

