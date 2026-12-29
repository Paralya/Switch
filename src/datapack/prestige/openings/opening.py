""" What only one level of prestige shows: its two camera shots up to the impact, what happens on the stage, and how the screen shows it. """
# Imports
from collections.abc import Callable, Sequence
from dataclasses import dataclass

from ...utils.camera import Shot

type Event = tuple[int | range, str]
""" A tick of the ceremony, or every tick of a range, and the command run then from the spawn of the lobby. """

# Constants
NO_LENS: str = """
vec2 lens(vec2 p, float tick) {
    return p;
}
"""
""" GLSL telling which point of the game a point of the screen shows, both counted from the middle, in screen heights. """

NO_PAINT: str = """
vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    return color;
}
"""
""" GLSL laying over the picture what only one level has, such as its sky. `p` is a point of the game, at the place `eye + ray * depth`. """

NO_AFTER: str = NO_PAINT.replace("paint", "after")
""" The same from the impact on, behind the title and around the badge. """


# Classes
@dataclass(frozen=True)
class Opening:
	shots: tuple[Shot, Shot]
	""" Flown from the reveal, then from ORBIT_TICK to the impact. """
	events: Callable[[], Sequence[Event]]
	""" Writes the functions of the opening, and returns what the ceremony runs. """
	light: str
	""" GLSL of `lobby_light`: how lit a place of the world is, and how much of the crest of a wave passes there. """
	lens: str = NO_LENS
	paint: str = NO_PAINT
	after: str = NO_AFTER
	drained: bool = True
	""" Whether the lobby loses its colours toward the hero as they climb. """

