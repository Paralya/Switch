""" The extinction: the camera dives onto a lobby that is all lit, and each heartbeat puts its lights out, down to the hero alone. """
# Imports
from ...utils.camera import Point
from ...utils.score import Cue
from ..definitions import BEAT_TICKS
from ..relics import downfall_events
from ..shots import CLIMB, first_shot, withdraw
from ..soundtrack import cue_events
from .opening import Event, Opening

# Constants
CLOSING_LIGHT: str = """
// The lobby starts lit. Each heartbeat puts out all but a smaller circle around the spawn, and the hero climbs in what is left of it.
vec2 lobby_light(vec3 place, float tick) {
    const float REACHES[] = float[](500.0, 110.0, 40.0, 13.0, 4.5);
    float spread = from_row(vec3(place.x, SPAWN.y, place.z), SPAWN);
    float reach = REACHES[0];
    float ring = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        float left = 1.0 - clamp((tick - BEATS[i].x) / 30.0, 0.0, 1.0);
        reach = mix(REACHES[i + 1], reach, left * left);
        ring += step(BEATS[i].x, tick) * left * crest(spread - reach, 1.0 + 0.07 * reach);
    }
    return vec2(1.0 - smoothstep(0.7 * reach, reach + 0.01, spread), 0.45 * ring);
}
"""


# Functions
def dive(tick: float, part: float) -> tuple[Point, Point]:
	""" From high above the amphitheatre, where the whole lobby is in the picture, down to the kiosk, short of the relics that fly out of it. """
	return withdraw(tick, 1 - 0.75 * part)


def extinction_events() -> list[Event]:
	return [
		*downfall_events(),
		*cue_events(*(
			Cue(tick=beat, sound="block.beacon.deactivate", volume=0.7, pitch=1.3 - 0.2 * index) for index, beat in enumerate(BEAT_TICKS)
		)),
	]


EXTINCTION: Opening = Opening(shots=(first_shot(dive), CLIMB), events=extinction_events, light=CLOSING_LIGHT)

