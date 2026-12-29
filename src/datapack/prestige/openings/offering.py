""" The offering: the hero holds one Sapphire out and lets it fall, the last thing they give up, while the camera backs out of the kiosk. """
# Imports
from stewbeet import Mem, write_function

from ...utils.camera import Point
from ...utils.easing import ease_in_out
from ...utils.score import Cue, note_pitch
from ..definitions import (
	BEAT_TICKS,
	CONVERGE_TICK,
	GIFT_FALLEN,
	GIFT_HELD,
	GIFT_LANDING,
	GIFT_TICK,
	IMPLODE_TICK,
	REVEAL_TICK,
	SEAT_TICK,
)
from ..props import cube, display_nbt, ease, sapphire_dust, stage_entity, viewers
from ..relics import climb_events, ring_events
from ..shots import CLIMB, first_shot
from ..soundtrack import cue_events
from .opening import Event, Opening

# Constants
GIFT_SCALE: float = 0.55
""" Blocks the Sapphire is wide. """

FALL: float = GIFT_HELD[1] - GIFT_FALLEN[1]
FALL_STEPS: int = 3
""" The fall speeds up over this many moves of equal length. """

GIFT_SPIN: int = 16
""" Degrees the fallen Sapphire turns every tick. """

GIFT_LIGHT: str = """
// The Sapphire the hero holds out shines alone before the first heartbeat.
vec2 lobby_light(vec3 place, float tick) {
    vec2 light = beats_light(from_row(vec3(place.x, SPAWN.y, place.z), SPAWN), tick, 0.125, vec2(0.09, 0.33));
    return vec2(max(light.x, 1.0 - smoothstep(0.3, 0.75, from_row(place, SPAWN + GIFT_HELD))), 0.45 * light.y);
}
"""


# Functions
def back_out(_tick: float, part: float) -> tuple[Point, Point]:
	""" Close on the Sapphire the hero holds out, then straight back out of the kiosk and through the gate of the lobby. """
	eased: float = ease_in_out(part) ** 1.25
	near: tuple[Point, Point] = (0.55, 1.8, -1.95), (0, (GIFT_HELD[1] + GIFT_FALLEN[1]) / 2 + 0.2, GIFT_HELD[2] / 2)
	far: tuple[Point, Point] = (0.4, 2.55, -10.5), (0, 1.4, 0)
	eye, target = (tuple(here + (there - here) * eased for here, there in zip(start, end, strict=True)) for start, end in zip(near, far, strict=True))
	return (eye[0], eye[1], eye[2]), (target[0], target[1], target[2])


def offering_events() -> list[Event]:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/stage/offering"
	body, gift = stage_entity("body"), stage_entity("gift")
	held, fallen = (" ".join(f"~{offset:g}" for offset in place) for place in (GIFT_HELD, GIFT_FALLEN))

	# /offer: a loaded crossbow nobody sees makes a mannequin hold both arms out
	write_function(f"{path}/offer", f"""
item replace entity {body} weapon.mainhand with crossbow[charged_projectiles=[{{id:"minecraft:arrow"}}],item_model="minecraft:air"]
execute as {body} at @s run rotate @s 180 25
execute at {body} run summon item_display {held} {display_nbt("gift", f"{ns}:sapphire", scale=cube(GIFT_SCALE), rotation="0f,0f")}
""")
	write_function(f"{path}/land", f"""
execute as {gift} run data merge entity @s {ease(3, scale=cube(GIFT_SCALE), translation=(0, 0.16 - FALL, 0))}
execute as {body} at @s run rotate @s 180 0
execute at {body} run particle {sapphire_dust()} {fallen} 0.1 0.05 0.1 0.12 14 force {viewers()}
execute at {body} run particle end_rod {fallen} 0.05 0.05 0.05 0.05 4 force {viewers()}
""")

	move: str = f"execute as {gift} run data merge entity @s"
	fall_ticks: int = (GIFT_LANDING - GIFT_TICK) // FALL_STEPS
	return [
		*ring_events(),
		*climb_events(),
		(SEAT_TICK + 1, f"function {path}/offer"),
		(GIFT_TICK, f"item replace entity {body} weapon.mainhand with air"),
		*(
			(GIFT_TICK + fall_ticks * step, f"{move} {ease(fall_ticks, scale=cube(GIFT_SCALE), translation=(0, -FALL * ((step + 1) / FALL_STEPS) ** 2, 0))}")
			for step in range(FALL_STEPS)
		),
		(GIFT_LANDING, f"function {path}/land"),
		(GIFT_LANDING + 3, f"{move} {ease(4, scale=cube(GIFT_SCALE), translation=(0, -FALL, 0))}"),
		(range(GIFT_TICK, IMPLODE_TICK), f"execute as {gift} at @s run rotate @s ~{GIFT_SPIN} ~"),
		(CONVERGE_TICK, f"{move} {ease(IMPLODE_TICK - CONVERGE_TICK, scale=cube(0.05), translation=(0, -FALL, 0))}"),
		(IMPLODE_TICK, f"kill {gift}"),
		*cue_events(
			Cue(tick=REVEAL_TICK + 2, sound="block.amethyst_block.break", volume=0.7, pitch=1.6),
			Cue(tick=REVEAL_TICK + 2, sound="block.note_block.chime", volume=0.8, pitch=note_pitch("chime", "D6")),
			Cue(tick=BEAT_TICKS[1], sound="block.amethyst_cluster.break", pitch=1.2),
			Cue(tick=BEAT_TICKS[1], sound="block.amethyst_block.break", volume=0.6, pitch=0.9),
		),
	]


OFFERING: Opening = Opening(shots=(first_shot(back_out), CLIMB), events=offering_events, light=GIFT_LIGHT)

