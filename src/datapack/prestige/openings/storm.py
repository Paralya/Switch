""" The storm: rain falls on the lobby, lightning strikes nearer at each heartbeat, and the last bolt hits the hero, who rises in an aura charged with it. """
# Imports
from ...utils.camera import Point
from ...utils.easing import ease_in_out
from ...utils.score import Cue
from ..definitions import BEAT_TICKS, IMPACT_TICK, IMPLODE_TICK, LIFT_HEIGHT, ORBIT_TICK, REVEAL_TICK, SPAWN, lifted
from ..props import stage_entity
from ..relics import ROOF, climb_events, ring_events, roof_events
from ..shots import around, first_shot, second_shot
from ..soundtrack import cue_events
from .opening import Event, Opening
from .shared_glsl import FLAME_GLSL

# Constants
NEARING: tuple[tuple[int, Point], ...] = tuple(zip(BEAT_TICKS, ((44, 2, 9), (7, 2, 26), (9, 2, 9), (0, ROOF + 1.8, 0)), strict=True))
CIRCLING: tuple[tuple[int, Point], ...] = tuple((ORBIT_TICK + tick, place) for tick, place in (
	(11, (-24, 2, 16)), (21, (12, 2, 9)), (30, (-34, 2, 30)), (39, (-11, 2, 12)), (47, (18, 2, 38)),
	(54, (-30, 2, 20)), (60, (8, 2, 24)), (66, (-9, 2, 16)), (71, (24, 2, 30)), (75, (-20, 2, 34)),
))
LEAVING: tuple[tuple[int, Point], ...] = tuple((IMPACT_TICK + tick, place) for tick, place in (
	(29, (-38, 2, 36)), (51, (40, 2, 48)), (72, (-52, 2, 60)), (90, (30, 2, 30)), (109, (-30, 2, 44)),
))
""" When and where lightning strikes, in blocks from the spawn: on the heartbeats, faster and faster as the hero rises, then far behind the badge. """

STRIKES_GLSL: str = FLAME_GLSL + f"""
const vec4 STRIKES[] = vec4[]({", ".join(
	f"vec4({SPAWN[0] + x}, {SPAWN[1] + y}, {SPAWN[2] + z}, {tick}.0)" for tick, (x, y, z) in (*NEARING, *CIRCLING, *LEAVING)
)});
const float ROOF = {ROOF:.1f};
"""

STORM_LIGHT: str = STRIKES_GLSL + """
// A strike lights the world in a few jolts, each one weaker.
float jolt(float since) {
    return hit(since, 9.0) * (0.55 + 0.45 * cos(since * 2.6));
}

// The storm leaves the lobby in a grey dusk, but for the places a strike lights around it.
vec2 lobby_light(vec3 place, float tick) {
    float lit = 0.36 + 0.44 * smoothstep(8.0, 2.0, length(place - SPAWN - vec3(0.0, ROOF + 1.0, 0.0)));
    for (int i = 0; i < STRIKES.length(); i++) {
        float flash = jolt(tick - STRIKES[i].w);
        if (flash > 0.01) {
            vec3 off = (place - STRIKES[i].xyz) / 13.0;
            lit += flash * (0.35 + 2.6 / (1.0 + dot(off, off) * 2.0));
        }
    }
    float close = tick < ORBIT_TICK ? 0.0 : 1.0 - smoothstep(2.0, 5.0, from_row(place, hero_at(ROOF, tick)));
    return vec2(max(lit, close), 0.0);
}
"""

STORM_PAINT: str = """
const vec3 HOT = vec3(0.86, 0.82, 1.0);
const vec3 AURA = vec3(0.71, 0.36, 1.0);

float jag(float x, float seed) {
    return mix(hash12(vec2(floor(x), seed)), hash12(vec2(floor(x) + 1.0, seed)), fract(x)) - 0.5;
}

// How far a bolt strays from its straight way, for each part of it. It ends where it strikes.
float swerve(float part, float seed) {
    float broken = 0.26 * jag(part * 5.0, seed) + 0.12 * jag(part * 13.0, seed + 3.0) + 0.05 * jag(part * 33.0, seed + 5.0);
    return broken * min(1.0, 7.0 * (1.0 - part)) * min(1.0, 7.0 * part);
}

vec2 bolt_at(vec2 top, vec2 foot, float part, float seed) {
    vec2 way = foot - top;
    return top + way * part + vec2(-way.y, way.x) * swerve(part, seed);
}

float bolt(vec2 p, vec2 top, vec2 foot, float seed, float width) {
    vec2 way = foot - top;
    float part = clamp(dot(p - top, way) / max(dot(way, way), 1.0e-5), 0.0, 1.0);
    float gap = length(p - bolt_at(top, foot, part, seed));
    return 1.6 * smoothstep(width, 0.3 * width, gap) + 0.22 * width / (gap + 0.6 * width) + 0.10 * exp(-gap * 16.0);
}

// A bolt from the clouds to the place it strikes, with three branches. What stands in front of the place hides it.
float strike(vec2 p, vec3 place, float depth, float seed) {
    if (dot(place - eye, ahead) < 1.0) return 0.0;
    vec3 foot = seen_at(place);
    vec2 top = seen_at(place + vec3(24.0 * hash12(vec2(seed, 1.0)) - 12.0, 78.0, 10.0)).xy;
    float light = bolt(p, top, foot.xy, seed, 0.0052);
    for (float i = 0.0; i < 3.0; i++) {
        float part = 0.32 + 0.19 * i;
        vec2 fork = bolt_at(top, foot.xy, part, seed);
        vec2 way = (foot.xy - top) * (0.34 - 0.06 * i);
        float side = 0.75 * (mod(i, 2.0) < 0.5 ? 1.0 : -1.0);
        light += 0.45 * bolt(p, fork, fork + mat2(cos(side), sin(side), -sin(side), cos(side)) * way, seed + 11.0 * (i + 1.0), 0.0030);
    }
    return light * step(foot.z - 1.5, depth);
}

vec3 strikes(vec2 p, float depth, float tick) {
    vec3 light = vec3(0.0);
    for (int i = 0; i < STRIKES.length(); i++) {
        float since = tick - STRIKES[i].w;
        if (since < 0.0 || since > 9.0) continue;

        // The bolt of the last heartbeat splits between the heroes of a group
        float struck = i == BEATS.length() - 1 ? Heroes : 1.0;
        for (float hero = 0.0; hero < struck; hero++) {
            vec3 place = STRIKES[i].xyz + (struck > 1.0 ? in_row(hero) : vec3(0.0));
            light += HOT * strike(p, place, depth, float(i) + 7.0 * hero + 40.0 * floor(since / 3.0)) * (0.4 + jolt(since)) * smoothstep(9.0, 5.0, since);
        }
    }
    return light;
}

// The aura of a hero, and the short arcs that crackle along its edge. Every arc jumps somewhere else a few times a second.
vec3 charged(vec2 p, vec3 heart, float depth, float force, float size, float tick, float seed) {
    vec3 at = beside(p, heart, depth);
    at.xy /= size;
    if (dot(at.xy, at.xy) > 14.0) return vec3(0.0);

    vec3 light = mix(AURA, HOT, 0.25) * flame(at.xy, tick) * (0.45 + 0.50 * force);
    for (float i = 0.0; i < 6.0; i++) {
        float jump = seed + 60.0 * i + floor(tick / 2.5 + 0.37 * i);
        if (hash12(vec2(jump, 2.0)) > 0.30 + 0.45 * force) continue;

        float from = 6.2831853 * hash12(vec2(jump, 5.0));
        float to = from + 0.55 + 0.65 * hash12(vec2(jump, 8.0));
        vec2 edge = vec2(0.66, 1.18);
        float arc = bolt(at.xy, edge * vec2(cos(from), sin(from)), edge * vec2(cos(to), sin(to)) * (1.0 + 0.35 * hash12(vec2(jump, 9.0))), jump, 0.034);
        light += mix(AURA, HOT, 0.75) * arc * (0.7 + 0.5 * force);
    }
    return light * at.z;
}

// A ceiling of clouds that the wind pushes, lit from inside by the lightning.
vec3 storm_sky(vec3 way, float tick, float flash) {
    vec2 at = way.xz / max(way.y + 0.22, 0.05) * 1.5 + vec2(0.012, 0.005) * tick + 60.0;
    float cloud = tiledFbm(at, vec2(128.0), 0.0, 5);
    float fold = tiledFbm(at * 2.3 + cloud * 1.5, vec2(256.0), 0.0, 4);
    vec3 sky = mix(vec3(0.030, 0.030, 0.052), vec3(0.150, 0.142, 0.205), smoothstep(0.32, 0.72, 0.6 * cloud + 0.4 * fold));
    sky += flash * vec3(0.52, 0.48, 0.80) * smoothstep(0.25, 0.80, cloud) * (0.4 + fold);
    return mix(sky, vec3(0.034, 0.034, 0.056) * (1.0 + 3.0 * flash), smoothstep(0.03, -0.16, way.y));
}

// Streaks falling on three cylinders around the camera, which what stands in front of them hides.
float rain(vec3 way, float far, float tick) {
    float light = 0.0;
    float wide = length(way.xz);
    for (float i = 0.0; i < 3.0; i++) {
        float radius = 2.6 * pow(2.1, i);
        if (radius > far * wide) break;
        float height = eye.y + way.y / wide * radius;
        float column = atan(way.x, way.z) * (30.0 + 24.0 * i) + 0.10 * height;
        float cell = floor(column);
        float drop = fract(height * 0.17 + tick * (0.17 + 0.05 * hash12(vec2(cell, i))) + hash12(vec2(i + 9.0, cell)));
        float thin = smoothstep(0.09, 0.02, abs(fract(column) - 0.2 - 0.6 * hash12(vec2(cell, i + 4.0))));
        light += thin * smoothstep(0.62, 0.95, drop) * smoothstep(1.0, 0.95, drop) * (0.42 - 0.08 * i);
    }
    return light;
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 way = normalize(ray);
    float flash = 0.0;
    for (int i = 0; i < STRIKES.length(); i++) flash += jolt(tick - STRIKES[i].w);
    color *= mix(vec3(0.78, 0.84, 1.10), vec3(1.0), min(flash, 1.0));
    float sky = smoothstep(95.0, 130.0, length(eye + ray * depth - SPAWN));
    if (sky > 0.0) color = mix(color, storm_sky(way, tick, flash), sky);

    color += strikes(p, depth, tick);
    color += vec3(0.62, 0.68, 0.90) * rain(way, depth * length(ray), tick) * (0.45 + 1.2 * min(flash, 1.0));
    if (tick < ORBIT_TICK) return color;

    // The heroes keep the charge, which grows until they fall silent
    float force = smoothstep(ORBIT_TICK, IMPLODE_TICK, tick);
    for (float hero = 0.0; hero < Heroes; hero++) color += charged(p, hero_at(ROOF, tick) + in_row(hero), depth, force, 1.0, tick, 400.0 * hero);
    return color;
}
"""

CHARGED_AFTER: str = """
// The storm goes on far behind the badge, and in the aura of the heroes.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float shown = smoothstep(3.0, 12.0, tick - IMPACT_TICK);
    for (float hero = 0.0; hero < Heroes; hero++) color += charged(p, hero_at(0.17, tick) + in_row(hero), depth, 0.3, 1.35, tick, 400.0 * hero) * 0.8 * shown;
    return color + strikes(p, depth, tick);
}
"""


# Functions
def prowl(_tick: float, part: float) -> tuple[Point, Point]:
	""" Around the hero on the roof, a little under their eyes, so that the sky fills the picture. """
	eased: float = ease_in_out(part)
	return around(radius=10.5 - 4.6 * eased, height=ROOF + 1.3 - 0.5 * eased, bearing=-78 + 92 * eased, target=(0, ROOF + 2.3 - 0.8 * eased, 0))


def crane(tick: float, part: float) -> tuple[Point, Point]:
	""" From the ground of the amphitheatre, where the hero is a flame in the storm, straight at them and up, always late, until it meets their face. """
	eased: float = ease_in_out(part)
	face: float = ROOF + lifted(tick) + 1.4
	low, high = 2.2, ROOF + LIFT_HEIGHT + 1.7
	return around(
		radius=12.5 - 8.7 * eased, height=low + (high - low) * ease_in_out((part - 0.08) / 0.86), bearing=30 - 25 * eased, target=(0, face - 0.1, 0),
	)


def storm_events() -> list[Event]:
	return [
		*roof_events(),
		*ring_events(),
		*climb_events(),
		(REVEAL_TICK, f"execute as {stage_entity('body')} at @s run rotate @s 180 -28"),
		*cue_events(
			*(Cue(tick=tick, sound="weather.rain", volume=0.35, pitch=0.9) for tick in range(REVEAL_TICK, IMPLODE_TICK - 10, 22)),
			*(Cue(tick=tick, sound="entity.lightning_bolt.impact", volume=0.35 + 0.1 * index, pitch=0.8) for index, tick in enumerate(BEAT_TICKS)),
			*(Cue(tick=tick, sound="entity.lightning_bolt.thunder", volume=0.16 + 0.05 * index, pitch=0.75) for index, tick in enumerate(BEAT_TICKS)),
			*(Cue(tick=tick, sound="entity.lightning_bolt.impact", volume=0.22, pitch=1 + 0.05 * index) for index, (tick, _) in enumerate(CIRCLING)),
			*(Cue(tick=tick, sound="entity.lightning_bolt.thunder", volume=0.14, pitch=0.6) for tick, _ in LEAVING),
			Cue(tick=ORBIT_TICK, sound="block.beacon.power_select", volume=0.7, pitch=0.7),
		),
	]


STORM: Opening = Opening(
	shots=(first_shot(prowl), second_shot(crane)), events=storm_events, light=STORM_LIGHT, paint=STORM_PAINT, after=CHARGED_AFTER, drained=False,
)

