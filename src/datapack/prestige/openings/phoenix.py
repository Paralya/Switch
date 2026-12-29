""" The phoenix: lava rises from under the lobby at each heartbeat until it swallows the hero, who comes out of it with wings and a tail of fire. """
# Imports
from ...utils.camera import Point
from ...utils.easing import ease_in_out
from ...utils.score import Cue
from ..definitions import BEAT_TICKS, CONVERGE_TICK, IMPACT_TICK, IMPLODE_TICK, ORBIT_TICK, REVEAL_TICK, SEAT_TICK, lifted
from ..props import share, stage_entity, viewers
from ..relics import ROOF, Flight, Pose, lift_off, roof_events, tumbled
from ..shots import around, first_shot, second_shot
from ..soundtrack import cue_events
from .opening import Event, Opening
from .plumage_glsl import PLUMAGE_GLSL
from .shared_glsl import FLAME_GLSL, MOTES_GLSL

# Constants
LEVELS: tuple[float, ...] = (-34, -13, -3.4, 0.7, 3.7)
SWALLOWED: float = 8
""" Blocks from the spawn the lava stands at when the curtain rises, then after each heartbeat, and once it has gone over the hero. """

EXIT_TICK: int = ORBIT_TICK + 15
""" The hero comes out of the lava, and opens their wings. """

LAVA_LIGHT: str = MOTES_GLSL + FLAME_GLSL + f"""
const float ROOF = {ROOF:.1f};
const float SWALLOWED = {SWALLOWED:.1f};
const float LEVELS[] = float[]({", ".join(str(float(level)) for level in LEVELS)});
const float EXIT_TICK = {EXIT_TICK}.0;
""" + """
// How high the lava stands: each heartbeat pushes it up, then it goes over the hero.
float lava_level(float tick) {
    float level = LEVELS[0];
    for (int i = 0; i < BEATS.length(); i++) level = mix(level, LEVELS[i + 1], ease_out((tick - BEATS[i].x) / 16.0));
    return SPAWN.y + mix(level, SWALLOWED, smoothstep(BEATS[3].x + 6.0, ORBIT_TICK - 5.0, tick)) + 0.10 * sin(tick * 0.23);
}

// The lava lights the lobby from below, and flares up on each heartbeat. The heroes light what is close to them, and what flies out of them.
vec2 lobby_light(vec3 place, float tick) {
    float beat = 0.0;
    for (int i = 0; i < BEATS.length(); i++) beat += hit(tick - BEATS[i].x, 14.0);
    float glow = exp(-max(place.y - lava_level(tick), 0.0) / 8.0) * (0.75 + 0.5 * beat);
    float flung = smoothstep(0.0, 6.0, tick - BEATS[1].x) * smoothstep(36.0, 24.0, tick - BEATS[1].x);
    float close = 1.0 - smoothstep(1.5 + 3.5 * flung, 4.5 + 5.0 * flung, from_row(place, hero_at(ROOF, tick)));
    return vec2(max(0.05 + glow, 0.8 * close * smoothstep(REVEAL_TICK, BEATS[0].x, tick)), 0.0);
}
"""

FIRE_PAINT: str = PLUMAGE_GLSL + """
// The colour of a flame from how hot it is, from red up to white. The one of the level goes from blue up to white.
vec3 fire(float heat, float blue) {
    vec3 rise = pow(vec3(max(heat, 0.0)), vec3(0.9, 1.8, 3.4));
    return mix(vec3(1.9, 0.60, 0.15) * rise, vec3(0.14, 0.62, 2.0) * rise.zyx, blue);
}

// How far from the heroes the fire has turned blue: it starts with them at CONVERGE_TICK, then runs over the lava.
float blue_front(float tick) {
    float since = max(tick - CONVERGE_TICK, 0.0);
    return since * (1.0 + 0.50 * since) - 0.01;
}

float turned(float spread, float tick) {
    float front = blue_front(tick);
    return smoothstep(0.0, 2.0 + 0.12 * front, front - spread);
}

// Dark plates that drift apart, and the heat in their cracks.
float lava_heat(vec2 at, float tick) {
    vec2 flow = at * 0.13 + vec2(0.006, 0.004) * tick + 90.0;
    float warp = tiledFbm(flow, vec2(256.0), 0.0, 4);
    float plates = tiledFbm(flow * 1.9 + 2.6 * warp, vec2(256.0), 0.0, 4);
    return 0.16 + 0.55 * warp * warp + 1.05 * pow(1.0 - abs(2.0 * plates - 1.0), 7.0);
}

vec3 smoke_sky(vec3 way, float tick, float blue) {
    vec2 at = way.xz / max(way.y + 0.24, 0.06) * 1.3 + vec2(0.004, 0.010) * tick + 70.0;
    float cloud = tiledFbm(at, vec2(128.0), 0.0, 5);
    vec3 smoke = mix(vec3(0.020, 0.008, 0.008), vec3(0.120, 0.042, 0.030), smoothstep(0.30, 0.72, cloud));
    return mix(smoke, smoke.zyx, blue) + fire(0.25 + 0.75 * cloud, blue) * exp(-abs(way.y) * 5.0) * 0.8;
}

// The plumage is drawn over the picture, for its feathers to stand out against the fire, and glows around the heroes.
vec3 plumage(vec3 color, vec2 p, vec3 ray, float depth, vec3 heart, float size, float open, float swept, float blue, float tick) {
    for (float hero = 0.0; hero < Heroes; hero++) {
        vec3 at = beside(p, heart + in_row(hero), depth);
        color += fire(0.42 * flame(at.xy / size, tick), blue) * at.z;
        float heat = tail(at.xy / size, open, tick);
        if (heat > 0.0) color = mix(color, fire(heat, blue), 0.92 * smoothstep(0.3, 0.9, at.z));
    }
    float heat = wings(ray, depth, heart, size, open, swept, tick);
    return heat > 0.0 ? mix(color, fire(heat, blue), 0.94) : color;
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 way = normalize(ray);
    vec3 place = eye + ray * depth;
    vec3 heart = hero_at(ROOF, tick);
    float level = lava_level(tick);

    // Everything takes the colour of the lava, the heroes less than the rest
    float close = 1.0 - smoothstep(0.9, 1.6, from_row(place, heart));
    vec3 tint = mix(vec3(1.35, 0.66, 0.40), vec3(0.45, 0.72, 1.40), turned(length(place - heart), tick));
    color *= mix(tint, mix(vec3(1.0), tint, 0.35) * 1.15, close);
    float sky = smoothstep(95.0, 130.0, length(place - SPAWN));
    if (sky > 0.0) color = mix(color, smoke_sky(way, tick, turned(150.0, tick)), sky);

    float far = depth * length(ray);
    float along = (level - eye.y) / (abs(ray.y) < 1.0e-4 ? 1.0e-4 : ray.y);
    if (along > 0.0 && along < depth) {
        vec3 spot = eye + ray * along;
        float off = along * length(ray);
        float spread = length(spot.xz - SPAWN.xz);
        float heat = lava_heat(spot.xz - SPAWN.xz, tick);

        // A wave leaves the kiosk on each heartbeat, then the place where the hero is about to come out boils
        for (int i = 0; i < BEATS.length(); i++) heat += 0.7 * hit(tick - BEATS[i].x, 20.0) * crest(spread - 1.6 * (tick - BEATS[i].x), 4.0);
        float out_since = tick - EXIT_TICK;
        heat += 1.5 * smoothstep(ORBIT_TICK, EXIT_TICK, tick) * exp(-spread * spread / 5.0) * (out_since < 0.0 ? 1.0 : exp(-out_since / 14.0));
        heat += 1.3 * hit(out_since, 26.0) * crest(spread - 0.45 * out_since, 0.8);
        float front = blue_front(tick);
        heat += 1.6 * step(CONVERGE_TICK, tick) * crest(spread - front, 1.0 + 0.10 * front);

        // Its edge glows where it meets what stands in it
        float blue = turned(spread, tick);
        heat += 0.9 * exp(-(far - off) * 1.1);
        color = mix(fire(0.5, blue), fire(heat, blue), exp(-off * 0.012));
        far = off;
        depth = along;
    }
    color = mix(color, fire(1.15 + 0.5 * tiledNoise(p * 4.0 + vec2(20.0, tick * 0.3), vec2(256.0)), 0.0), smoothstep(-0.1, 0.5, level - eye.y));
    color += fire(1.25, turned(8.0, tick)) * motes(way, far, 0.09 * tick, 0.34, vec2(0.75));
    if (tick < EXIT_TICK - 3.0) return color;

    // The wings open as the hero comes out, then close a little around them
    float opened = ease_out((tick - EXIT_TICK) / 15.0);
    float closing = smoothstep(IMPLODE_TICK - 12.0, IMPLODE_TICK, tick);
    float blue = turned(length(beside(p, heart, depth).xy), tick);
    return plumage(color, p, ray, depth, heart, 1.0, opened * (1.0 - 0.5 * closing), mix(mix(1.30, 0.26, opened), -0.55, closing), blue, tick);
}
"""

EMBER_AFTER: str = """
// The wings open again behind the hero, blue as their badge, over the embers that fall.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float since = tick - IMPACT_TICK;
    if (since < 2.0) return color;
    color += fire(1.2, 1.0) * motes(normalize(ray), depth * length(ray), -0.05 * since, 0.30, vec2(0.75)) * smoothstep(2.0, 14.0, since);
    float open = ease_out((since - 2.0) / 18.0);
    return plumage(color, p, ray, depth, hero_at(0.17, tick), 1.9, open, mix(1.30, 0.22, open), 1.0, tick);
}
"""


# Functions
def descend(_tick: float, part: float) -> tuple[Point, Point]:
	""" From above the hero, the lava glowing far below them, down to their face as it comes up. """
	eased: float = ease_in_out(part)
	return around(radius=9 - 4.3 * eased, height=ROOF + 7 - 5.4 * eased, bearing=-76 + 88 * eased, target=(0, ROOF + 0.4 + eased, 0))


def soar(tick: float, part: float) -> tuple[Point, Point]:
	""" Over the lava that boils, then up with the hero, from their side to their face. """
	eased: float = ease_in_out(part)
	face: float = max(SWALLOWED + 0.6, ROOF + lifted(tick) + 1.0)
	return around(radius=8.6 - 3.4 * eased, height=face + 1.1 - 0.9 * eased, bearing=-62 * (1 - eased), target=(0, face, 0))


def erupted(band: int, since: float) -> Pose:
	""" Thrown up by the second heartbeat, then down over the edge of the roof into the lava, as anything that falls. """
	out: float = 0.3 + (0.10 + 0.07 * share(band, 0.618)) * since
	up: float = (0.40 + 0.22 * share(band, 0.382)) * since - 0.024 * since**2
	return Pose(0.5 * min(since / 3, 1), (out, up, 0), tumbled(band, 2 * since))


def phoenix_events() -> list[Event]:
	body: str = stage_entity("body")
	eruption: Flight = Flight("phoenix/erupt", tuple(range(3, 37, 3)), erupted)
	eruption.write()
	return [
		*roof_events(),
		*eruption.events(BEAT_TICKS[1]),
		(SEAT_TICK + 2, f"execute as {body} at @s run rotate @s 180 38"),
		(BEAT_TICKS[1], f"execute at {body} run particle lava ~ ~1 ~ 0.3 0.5 0.3 0 24 force {viewers()}"),
		(range(BEAT_TICKS[1] + 22, BEAT_TICKS[1] + 34), f"particle lava ~ ~1.4 ~ 3 0.1 3 0 2 force {viewers()}"),
		(range(BEAT_TICKS[3] - 2, BEAT_TICKS[3] + 10), f"execute as {body} at @s run rotate @s ~ ~-7"),
		(ORBIT_TICK, f"kill {stage_entity('relic')}"),
		(ORBIT_TICK, lift_off()),
		(EXIT_TICK, f"particle lava ~ ~{SWALLOWED:g} ~ 0.7 0.1 0.7 0 60 force {viewers()}"),
		(range(EXIT_TICK, CONVERGE_TICK), f"execute at {body} run particle flame ~ ~0.6 ~ 0.35 0.6 0.35 0.03 2 force {viewers()}"),
		(range(CONVERGE_TICK, IMPLODE_TICK), f"execute at {body} run particle soul_fire_flame ~ ~0.6 ~ 0.35 0.6 0.35 0.03 2 force {viewers()}"),
		*cue_events(
			*(Cue(tick=tick, sound="block.lava.ambient", volume=0.9, pitch=0.6) for tick in range(REVEAL_TICK, ORBIT_TICK, 24)),
			*(Cue(tick=tick, sound="item.firecharge.use", volume=0.3 + 0.08 * index, pitch=0.55 + 0.08 * index) for index, tick in enumerate(BEAT_TICKS)),
			*(Cue(tick=tick, sound="block.lava.pop", pitch=0.6 + 0.1 * index) for index, tick in enumerate(BEAT_TICKS)),
			Cue(tick=BEAT_TICKS[3] + 7, sound="item.bucket.empty_lava", pitch=0.6),
			Cue(tick=EXIT_TICK, sound="entity.blaze.shoot", volume=0.6, pitch=0.6),
			Cue(tick=EXIT_TICK, sound="item.bucket.fill_lava", pitch=0.7),
			Cue(tick=EXIT_TICK + 2, sound="entity.ender_dragon.flap", volume=0.8, pitch=0.8),
			*(Cue(tick=tick, sound="block.fire.ambient", pitch=0.8) for tick in range(EXIT_TICK, IMPLODE_TICK, 20)),
			Cue(tick=CONVERGE_TICK, sound="block.respawn_anchor.charge", volume=0.6, pitch=1.3),
			Cue(tick=IMPLODE_TICK - 10, sound="entity.ender_dragon.flap", volume=0.8, pitch=1.2),
			Cue(tick=IMPACT_TICK + 5, sound="entity.ender_dragon.flap", volume=0.7, pitch=0.7),
		),
	]


PHOENIX: Opening = Opening(
	shots=(first_shot(descend), second_shot(soar)), events=phoenix_events, light=LAVA_LIGHT, paint=FIRE_PAINT, after=EMBER_AFTER, drained=False,
)

