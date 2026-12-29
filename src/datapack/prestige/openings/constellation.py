""" The constellation: sitting on the edge of the roof, the hero watches five stars join into the V of Taurus, then rises into it as they fall. """
# Imports
from stewbeet import Mem, write_function

from ...utils.camera import Point
from ...utils.easing import ease_in_out
from ...utils.score import Cue, note_pitch
from ..definitions import BEAT_TICKS, CONVERGE_TICK, IMPACT_TICK, ORBIT_TICK, REVEAL_TICK, SEAT_TICK, SPAWN, lifted
from ..props import at_each_place, hero_body, stage_entity
from ..relics import climb_events, leap
from ..shots import around, first_shot, second_shot
from ..soundtrack import cue_events
from .opening import Event, Opening

# Constants
HYADES: tuple[tuple[float, float], ...] = ((-1.55, 3.63), (-1.05, 1.85), (0, 0), (1.11, 1.73), (1.64, 3.78))
""" The five stars that draw a V on the head of Taurus, once it stands upright, in degrees of the sky from its foot. Aldebaran is the first. """

STAR_FOOT: float = 27
STAR_SPREAD: float = 13.5
STAR_DEPTH: float = 100
""" Blocks above the spawn of the foot of the V, blocks a degree takes, and blocks south of the spawn, where the camera looks. """

LEAP: float = 5
""" Blocks above the spawn the hero takes off from, right above the roof. """

LIGHT_DELAY: int = 9
""" A star lights up this long after the heartbeat that draws the line to it, on the last note of its arpeggio. """

FALLS: tuple[int, ...] = tuple(CONVERGE_TICK - 2 + 5 * star for star in range(len(HYADES)))
FALL_TICKS: int = 14
""" When each star leaves the sky for the hero, and how long it falls. """

NIGHT_LIGHT: str = f"""
const float LEAP = {LEAP:.1f};
""" + """
// The night leaves the lobby in the dark, but for the hero and a light that runs over the roofs with each heartbeat.
vec2 lobby_light(vec3 place, float tick) {
    float spread = from_row(place, tick < ORBIT_TICK ? SPAWN + vec3(0.0, 4.5, 2.0) : hero_at(LEAP, tick));
    return vec2(max(0.34, 1.0 - smoothstep(4.0, 9.0, spread)), 0.4 * beats_light(spread, tick, 0.3, vec2(0.15, 0.30)).y);
}
"""

STARRY_PAINT: str = f"""
const vec3 STARS[] = vec3[]({", ".join(
	f"vec3({SPAWN[0] - x * STAR_SPREAD}, {SPAWN[1] + STAR_FOOT + y * STAR_SPREAD}, {SPAWN[2] + STAR_DEPTH})" for x, y in HYADES
)});
const float LIGHTS[] = float[]({", ".join(map(str, (REVEAL_TICK + 5.0, *(tick + LIGHT_DELAY + 0.0 for tick in BEAT_TICKS))))});
const float FALLS[] = float[]({", ".join(str(float(tick)) for tick in FALLS)});
const float FALL_TICKS = {FALL_TICKS}.0;
""" + """
const vec3 LINE = vec3(0.31, 0.90, 0.95);
const float SIZES[] = float[](0.030, 0.017, 0.020, 0.018, 0.022);
const vec3 TINTS[] = vec3[](vec3(1.0, 0.66, 0.36), vec3(0.80, 0.90, 1.0), vec3(1.0, 0.90, 0.72), vec3(0.94, 0.94, 1.0), vec3(1.0, 0.86, 0.64));

// The sky turns around the pole, which is right behind the hero at the end of their climb.
const vec3 POLE = normalize(vec3(0.0, 0.1, 1.0));
const vec3 POLE_SIDE = normalize(cross(POLE, vec3(0.0, 1.0, 0.0)));
const vec3 POLE_TOP = cross(POLE_SIDE, POLE);
const float RING = 0.0065;

// The stars, each on a ring around the pole. The faster the sky turns, the longer the arc that a star leaves behind it.
vec3 sky_stars(vec3 way, float turn, float trail) {
    float away = acos(clamp(dot(way, POLE), -1.0, 1.0));
    float ring = floor(away / RING);
    float cells = max(floor(sin(away) * 40.0), 3.0);
    float around = (atan(dot(way, POLE_SIDE), dot(way, POLE_TOP)) - turn) * cells / 6.2831853;
    vec3 light = vec3(0.0);
    for (float i = 0.0; i < 4.0; i++) {
        vec2 cell = vec2(mod(floor(around) + i, cells), ring);
        if (hash12(cell) > 0.34) continue;
        float bright = pow(hash12(cell + 31.0), 5.0);
        float behind = (floor(around) + i + hash12(cell + 7.0) - around) * 6.2831853 / cells;
        vec2 gap = vec2(away - (ring + 0.3 + 0.4 * hash12(cell + 13.0)) * RING, (behind - clamp(behind, 0.0, trail)) * sin(away));
        float size = max(0.0012 + 0.0018 * bright, 1.2 / ScreenSize.y);
        float spot = smoothstep(size, 0.25 * size, length(gap)) * (1.0 - 0.8 * clamp(behind / max(trail, 0.001), 0.0, 1.0));
        light += spot * (0.42 + 1.5 * bright) * mix(vec3(1.0, 0.84, 0.70), vec3(0.70, 0.83, 1.0), hash12(cell + 19.0));
    }
    return light;
}

vec3 night_sky(vec3 way, float tick) {
    float fast = max(tick - ORBIT_TICK, 0.0);
    float turn = 0.0018 * tick + 0.00022 * fast * fast;
    vec3 sky = mix(vec3(0.030, 0.044, 0.105), vec3(0.004, 0.008, 0.030), smoothstep(-0.05, 0.65, way.y));

    // The Milky Way, which turns along with the stars
    vec3 still = way * cos(turn) - cross(POLE, way) * sin(turn) + POLE * dot(POLE, way) * (1.0 - cos(turn));
    float off = dot(still, normalize(vec3(0.74, 0.62, -0.10)));
    vec2 cloud = vec2(atan(still.y - still.x, still.z) * 6.0 + 40.0, off * 11.0 + 40.0);
    float haze = exp(-off * off * 13.0) * smoothstep(0.30, 0.85, tiledFbm(cloud, vec2(128.0), 0.0, 5));
    float dust = exp(-off * off * 70.0) * smoothstep(0.45, 0.75, tiledFbm(cloud * 1.7 + 17.0, vec2(256.0), 0.0, 4));
    sky += mix(vec3(0.20, 0.23, 0.46), vec3(0.50, 0.36, 0.44), exp(-off * off * 60.0)) * haze * (1.0 - 0.75 * dust);
    return sky + sky_stars(way, turn, 0.0036 * fast);
}

// Where a star of the constellation is. It falls into a hero from so far that only its last part would show at an even speed.
vec3 star_at(int i, float tick) {
    vec3 heart = hero_at(LEAP, tick) + in_row(mod(float(i), Heroes));
    return heart + (STARS[i] - heart) * pow(0.012, clamp((tick - FALLS[i]) / FALL_TICKS, 0.0, 1.0));
}

// A star seen through a lens: its disc, its halo and four rays.
float shine(vec2 gap, float size) {
    float away = length(gap);
    vec2 off = abs(gap) / size;
    float rays = exp(-9.0 * off.x - 0.55 * off.y) + exp(-9.0 * off.y - 0.55 * off.x);
    return 1.4 * smoothstep(0.42 * size, 0.18 * size, away) + 0.55 * exp(-2.2 * away / size) + 0.07 * exp(-0.5 * away / size) + 0.7 * rays;
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 place = eye + ray * depth;
    float close = 1.0 - smoothstep(5.0, 9.0, from_row(place, hero_at(LEAP, tick)));
    color *= mix(vec3(0.46, 0.60, 1.05), vec3(1.0), tick < ORBIT_TICK ? 0.35 : close);
    float sky = smoothstep(95.0, 125.0, length(place - SPAWN));
    if (sky > 0.0) color = mix(color, night_sky(normalize(ray), tick), sky);

    vec3 before = vec3(0.0);
    float left = 0.0;
    for (int i = 0; i < STARS.length(); i++) {
        vec3 star = seen_at(star_at(i, tick));
        float clear = mix(0.25, 1.0, step(star.z, depth + 1.0));
        float there = step(tick, FALLS[i] + FALL_TICKS);
        float size = SIZES[i] * (1.0 + 1.8 * hit(tick - LIGHTS[i], 12.0) + 0.06 * sin(tick * 0.8 + float(i) * 2.4)) * clamp(pow(60.0 / star.z, 0.5), 1.0, 3.0);
        color += TINTS[i] * shine(p - star.xy, size) * smoothstep(0.0, 2.0, tick - LIGHTS[i]) * there * clear;

        // Each heartbeat draws the line from the star before, short of both as on a map of the sky
        if (i > 0 && tick > BEATS[i - 1].x) {
            float drawn = ease_out((tick - BEATS[i - 1].x) / float(LIGHTS[i] - BEATS[i - 1].x));
            vec2 path = star.xy - before.xy;
            vec2 unit = path / max(length(path), 0.001);
            float along = clamp(dot(p - before.xy, unit), 0.024, max(drawn * length(path) - 0.024, 0.024));
            float gap = length(p - before.xy - unit * along);
            float line = 0.75 * smoothstep(0.0026, 0.0008, gap) + 0.16 * exp(-gap * 110.0);
            float head = (1.0 - smoothstep(0.75, 1.0, drawn)) * exp(-190.0 * length(p - before.xy - unit * drawn * length(path)));
            color += (mix(LINE, vec3(0.85, 0.93, 1.0), 0.45) * line + 1.6 * head) * there * left * clear;
        }
        before = star;
        left = there;

        // The hero lights up as each star reaches them
        vec3 heart = seen_at(hero_at(LEAP, tick) + in_row(mod(float(i), Heroes)));
        color += TINTS[i] * hit(tick - FALLS[i] - FALL_TICKS, 9.0) * (0.02 / (dot(p - heart.xy, p - heart.xy) + 0.03));
    }
    return color;
}
"""

METEORS_AFTER: str = """
// A meteor shower crosses the sky behind the badge: every star falls the same way, and leaves a trail that dies out from its tail.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    for (float i = 0.0; i < 40.0; i++) {
        float bright = pow(hash12(vec2(i, 1.0)), 2.0);
        float age = (tick - IMPACT_TICK - 8.0 - 3.4 * i) / (17.0 - 5.0 * bright);
        if (age < 0.0 || age > 2.0) continue;

        // Through the empty space on both sides of the lobby too, down to under it
        vec3 from = SPAWN + vec3(400.0 * hash12(vec2(i, 3.0)) - 110.0, 34.0 + 40.0 * hash12(vec2(i, 5.0)), 70.0 + 80.0 * hash12(vec2(i, 7.0)));
        vec3 way = vec3(-150.0, -130.0, 0.0) * (0.7 + 0.4 * bright);
        vec3 head = seen_at(from + way * min(age, 1.0));
        vec2 path = head.xy - seen_at(from + way * clamp(age - 0.8, 0.0, 0.99)).xy;
        float part = clamp(1.0 - dot(head.xy - p, path) / max(dot(path, path), 1.0e-6), 0.0, 1.0);
        float gap = length(p - head.xy + path * (1.0 - part));
        float size = 0.0034 + 0.0040 * bright;
        float trail = part * (1.8 * smoothstep(size * (0.3 + 0.7 * part), 0.0, gap) + 0.50 * part * exp(-gap * 90.0));
        vec3 tint = mix(vec3(0.70, 0.85, 1.0), TINTS[int(mod(i, 5.0))], 0.6);
        color += tint * (trail * smoothstep(2.0, 1.0, age) + shine(p - head.xy, 6.0 * size) * smoothstep(1.15, 0.9, age)) * step(head.z - 2.0, depth);
    }
    return color;
}
"""


# Functions
def watch(_tick: float, part: float) -> tuple[Point, Point]:
	""" Over the shoulder of the hero, then back above the roof, the eyes going up from them to the sky. """
	eased: float = ease_in_out(part)
	x, y, z = 1.5 - 1.5 * eased, 5.7 + 1.9 * eased, 0.5 - 6.6 * eased
	return (x, y, z), (x - 1.4 * (1 - eased), y + 0.2 + 1.5 * ease_in_out(part / 0.6), z + 12)


def ascend(tick: float, part: float) -> tuple[Point, Point]:
	""" In front of the hero, from below them up to their face, the V opening behind them. """
	eased: float = 1 - (1 - part) ** 2
	face: float = LEAP + lifted(tick) + 1.45
	return around(radius=7.4 - 3.6 * eased, height=face - 2.2 + 2.3 * eased, bearing=-42 * (1 - eased), target=(0, face, 0))


def constellation_events() -> list[Event]:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/stage/constellation"
	body: str = stage_entity("body")

	# /sit, then /sit_down (macro: slot and height, at the place of a hero): a player who rides anything sits on it
	write_function(f"{path}/sit", f"""
{at_each_place(lambda slot, east: f"run function {path}/sit_down {{slot:{slot},height:{4 if east else 3.5}}}")}
execute as {body} at @s run rotate @s 0 -18
""")
	write_function(f"{path}/sit_down", f"""
$summon item_display ~ ~$(height) ~3.15 {{Tags:["{ns}.prestige.stage","{ns}.prestige.seat"]}}
$execute positioned ~ ~$(height) ~3.15 run ride {hero_body("$(slot)")} mount @n[type=item_display,tag={ns}.prestige.seat]
""")
	return [
		(SEAT_TICK + 1, f"function {path}/sit"),
		(ORBIT_TICK, f"execute as {body} run ride @s dismount"),
		(ORBIT_TICK, leap(LEAP)),
		*climb_events(),
		*cue_events(
			Cue(tick=REVEAL_TICK + 5, sound="block.note_block.chime", volume=0.7, pitch=note_pitch("chime", "A5")),
			*(
				Cue(tick=tick + LIGHT_DELAY, sound="block.note_block.chime", volume=0.7, pitch=note_pitch("chime", note))
				for tick, note in zip(BEAT_TICKS, ("D6", "F6", "G6", "A6"), strict=True)
			),
			*(Cue(tick=tick + LIGHT_DELAY, sound="block.amethyst_block.chime", volume=0.8, pitch=1.2) for tick in BEAT_TICKS),
			*(
				Cue(tick=tick + FALL_TICKS, sound="block.note_block.chime", volume=0.8, pitch=note_pitch("chime", note))
				for tick, note in zip(FALLS, ("A5", "C#6", "E6", "A6", "C#7"), strict=True)
			),
			*(Cue(tick=IMPACT_TICK + delay, sound="block.amethyst_block.chime", volume=0.5, pitch=1.5) for delay in (22, 45, 71, 92, 118)),
		),
	]


CONSTELLATION: Opening = Opening(
	shots=(first_shot(watch), second_shot(ascend)), events=constellation_events,
	light=NIGHT_LIGHT, paint=STARRY_PAINT, after=METEORS_AFTER, drained=False,
)

