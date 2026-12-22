""" Screen effect of the thaw, the ceremony of a session: the screen freezes, cracks with each block of ice and shatters when it bursts.

Each number of groups has its shader, and three chains of it one after the other. The clock of a chain starts late on a client that is loading,
so the next one puts it right behind a screen that shows nothing.
"""
# Imports
from beet import FragmentShader, Texture
from stewbeet import POST_SHADER_HEADER, Mem, post_uniform, timed_post_effect

from ..datapack.competitive.ceremony.definitions import CRACK_DELAYS, CUT_TICKS, OPENING_END, REVEAL_TICK, SEAT_TICK, SHOWS
from .frost import FROST_SIZE, frost_texture
from .intro.card import BLUR_TARGETS, blur_passes, hex_floats

# Constants
PART_STARTS: dict[str, int] = {"freeze": 0, "opening": SEAT_TICK, "show": OPENING_END}
""" The tick of the ceremony at which each chain is added. """

ACCENTS: tuple[str, ...] = ("#FFC846", "#CFE3F5", "#E8894A")
""" Light of the burst, by row of the ranking. """

THAW_FSH: str = """
uniform sampler2D ClockSampler;
uniform sampler2D InSampler;
uniform sampler2D DepthSampler;
uniform sampler2D BlurSampler;
uniform sampler2D FrostSampler;

layout(std140) uniform ThawConfig {
    float Start;
};

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

#define BAR 0.105
#define SPOKES 13.0
#define RINGS 3.6
const vec3 ICE[] = vec3[](vec3(0.29, 0.47, 0.72), vec3(0.29, 0.59, 0.77), vec3(0.42, 0.80, 0.90), vec3(0.66, 0.97, 1.0), vec3(0.93, 1.0, 1.0));

// Of whole numbers: with a sine, two neighbours may not agree on the corner they share, which shows as squares.
vec2 hash(vec2 cell) {
    uvec2 v = uvec2(ivec2(cell) + 4096) * uvec2(1664525u, 22695477u) + 1013904223u;
    v.x += v.y * 1664525u;
    v.y += v.x * 1664525u;
    v ^= v >> 16u;
    v.x += v.y * 1664525u;
    v.y += v.x * 1664525u;
    v ^= v >> 16u;
    return vec2(v & 65535u) / 65535.0;
}

// Where the crack of an index is, in steps of one crack.
float crack(float index, float row) {
    return index + 0.75 * (hash(vec2(mod(index, SPOKES), row)).x - 0.5);
}

// The shard of the broken screen that holds a point. Straight cracks leave the point of impact, and others join them two by two.
vec2 shard(vec2 p) {
    float turn = (atan(p.y, p.x) / 6.2831853 + 0.5) * SPOKES;
    float spoke = floor(turn);
    spoke += step(crack(spoke + 1.0, 50.0), turn) - step(turn, crack(spoke, 50.0));
    vec2 sides = (vec2(crack(spoke, 50.0), crack(spoke + 1.0, 50.0)) / SPOKES - 0.5) * 6.2831853;
    float middle = 0.5 * (sides.x + sides.y);
    float away = dot(p, vec2(cos(middle), sin(middle)));

    float row = mod(spoke, SPOKES) + 100.0;
    float reached = sqrt(max(away, 0.0)) * RINGS;
    float ring = floor(reached);
    ring += step(crack(ring + 1.0, row), reached) - step(reached, crack(ring, row));
    return vec2(mod(spoke, SPOKES), ring);
}

// The frost at a pixel of the art, counted from the closest edges: when it freezes, its shade and the streaks of its glass.
vec3 frost_at(vec2 cell, vec2 grid) {
    vec2 size = vec2(textureSize(FrostSampler, 0));
    vec2 texel = mix(cell, size - grid + cell, step(grid * 0.5, cell));
    return texelFetch(FrostSampler, ivec2(clamp(texel, vec2(0.0), size - 1.0)), 0).rgb * 255.0;
}

void main() {
    float tick = clock_elapsed(texture(ClockSampler, vec2(0.5)), GameTime) + Start;
    vec2 aspect = vec2(ScreenSize.x / ScreenSize.y, 1.0);
    vec2 p = (texCoord - 0.5) * aspect;
    float r = length(p);

    // The ice is drawn in square pixels, a whole number of the ones of the screen, with y going down
    float unit = max(1.0, round(ScreenSize.y / textureSize(FrostSampler, 0).y));
    vec2 grid = floor(ScreenSize / unit);
    vec2 art = min(floor(vec2(texCoord.x, 1.0 - texCoord.y) * ScreenSize / unit), grid - 1.0);
    vec2 center = (art + 0.5) * unit / ScreenSize;
    vec2 pixel = (vec2(center.x, 1.0 - center.y) - 0.5) * aspect;
    float side = unit / ScreenSize.y;

    // The act being played: its burst gives the colours back until the next one starts
    vec4 act = ACTS[0];
    vec3 accent = ACCENTS[0];
    for (int i = 1; i < ACTS.length(); i++) {
        if (tick >= ACTS[i].x) { act = ACTS[i]; accent = ACCENTS[i]; }
    }
    float since = tick - act.z;
    float freed = step(0.0, since);

    // How far the frost has grown: over the whole screen at first, then on the edges, closer at each creak
    float grown = tick < REVEAL_TICK
        ? 260.0 * smoothstep(0.0, SEAT_TICK - 1.0, tick)
        : mix(260.0, 40.0, smoothstep(REVEAL_TICK, REVEAL_TICK + 36.0, tick));

    // Cracks grow from a point near the middle at each creak, and their shards fly away at the burst
    vec2 impact = 0.12 * (hash(act.xy) - 0.5);
    float thrown = 1.0 + 0.11 * max(since, 0.0);
    vec2 inner = (pixel - impact) / thrown;
    vec2 piece = shard(inner);
    vec2 random = hash(piece + 7.0);
    float reach = 0.0;
    for (int i = 0; i < CREAKS.length(); i++) {
        float creak = smoothstep(0.0, 2.0, tick - act.y - CREAKS[i]);
        reach = max(reach, 0.5 * float(i + 1) * creak);
        grown += 24.0 * creak * step(act.y, tick);
    }
    float broken = step(length(inner), reach * (0.7 + 0.6 * random.x)) * step(act.y, tick);
    float held = freed > 0.5 ? step(since, 3.0 + 9.0 * random.y) : 1.0;
    broken *= held;
    float edge = broken * float(piece != shard(inner + vec2(side, 0.0) / thrown) || piece != shard(inner - vec2(0.0, side) / thrown));
    float bevel = broken * float(piece != shard(inner - vec2(side, 0.0) / thrown) || piece != shard(inner + vec2(0.0, side) / thrown));
    float glint = broken * step(0.5, random.x) * step(mod(art.x + art.y + floor(random.y * 90.0), 90.0), 5.0 + 9.0 * random.x);

    // The frost goes with the shards
    vec2 carried = freed > 0.5 ? floor(((inner + impact) / aspect * vec2(1.0, -1.0) + 0.5) * ScreenSize / unit) : art;
    vec3 ice = frost_at(carried, grid);
    float frozen = step(ice.r, grown) * step(0.5, grown) * mix(1.0, broken, freed);
    float shadow = step(ice.g, 0.5) * step(0.5, frost_at(carried - 1.0, grid).g);

    vec2 bent = (random - 0.5) * broken * (0.018 + 0.02 * max(since, 0.0));
    float shake = 0.011 * (freed * exp(-since / 5.0) + step(act.y, tick) * exp(-max(tick - act.y, 0.0) / 3.0));
    bent += shake * vec2(sin(tick * 5.1), cos(tick * 6.7));
    vec2 uv = clamp(mix(texCoord, vec2(center.x, 1.0 - center.y), frozen) + bent / aspect, 0.001, 0.999);
    vec3 scene = texture(InSampler, uv).rgb;
    scene = 1.0 - (1.0 - scene) * (1.0 - 0.22 * texture(BlurSampler, uv).rgb);

    // Cold and dark, then the colours spread from the group once it is free
    float depth = min(0.05 / max(texture(DepthSampler, uv).r, 1.0e-6), 400.0);
    float front = max(since, 0.0) * (1.2 + 0.12 * max(since, 0.0));
    float warm = freed * (1.0 - smoothstep(0.75 * front, front + 0.01, depth));
    float light = dot(scene, vec3(0.2126, 0.7152, 0.0722));
    vec3 cold = mix(vec3(light) * vec3(0.55, 0.8, 1.1), scene * vec3(0.72, 0.9, 1.12), 0.5) * 1.12;
    vec3 color = mix(cold, scene * 1.06, warm);
    color += accent * freed * exp(-since / 16.0) * exp(-pow((depth - front) / (1.5 + 0.12 * front), 2.0)) * (light + 0.12);

    // The ice on the screen: frosted glass, the needles and their shadow, a bright line where it is freezing, and a few sparkles
    int shade = int(ice.g + 0.5);
    vec3 needle = ICE[shade];
    vec2 star = hash(carried + 31.0);
    needle += step(0.97, star.x) * step(2.5, ice.g) * smoothstep(0.75, 1.0, sin(tick * 0.22 + star.y * 40.0));
    vec3 behind = texture(BlurSampler, uv).rgb * vec3(0.75, 0.95, 1.2);
    vec3 glass = mix(behind, ICE[0] * (0.8 + 0.22 * ice.b), 0.42) * (1.0 - 0.3 * shadow);
    vec3 hoar = shade == 0 ? glass : needle * (0.72 + 0.6 * dot(behind, vec3(0.33)));
    hoar = mix(hoar, ICE[3], 0.6 * smoothstep(5.0, 0.0, grown - ice.r) * step(grown, 259.0));
    color = mix(color, hoar, frozen);

    // The broken glass, with the light of the group leaking through it
    float charge = step(act.y, tick) * (freed > 0.5 ? exp(-since / 4.0) : pow(clamp((tick - act.y) / (act.z - act.y), 0.0, 1.0), 2.0));
    color *= 1.0 + broken * (0.5 * random.x - 0.25);
    color += broken * ICE[2] * 0.13 * glint;
    color = mix(color, ICE[1] * 0.8, bevel * 0.55);
    color = mix(color, mix(ICE[4], accent * 1.5, charge * 0.8), edge);
    color += accent * charge * 0.75 * exp(-5.0 * length(p - impact));
    color += mix(vec3(1.0), accent, clamp(since / 5.0, 0.0, 1.0)) * freed * exp(-since / 3.5) * 0.85;
    color *= 1.0 - 0.4 * smoothstep(0.4, 1.1, r) * (1.0 - 0.5 * warm);

    // Every act opens on a short black, where the clock may jump
    for (int i = 0; i < ACTS.length(); i++) color *= smoothstep(0.5, CUT_TICKS, abs(tick - ACTS[i].x));

    // Cinema bars, which close on the last picture
    float closed = smoothstep(FADE_TICK, END_TICK - 2.0, tick);
    float bar = mix(BAR * smoothstep(REVEAL_TICK - 6.0, REVEAL_TICK + 14.0, tick), 0.5, closed * closed);
    fragColor = vec4(color * step(bar, texCoord.y) * step(bar, 1.0 - texCoord.y) * (1.0 - closed), 1.0);
}
"""


# Functions
def write_thaw_effects() -> None:
	""" Register a shader and its chains per number of groups on the podium. """
	ns: str = Mem.ctx.project_id
	Mem.ctx.assets[ns].textures["effect/competitive/frost"] = Texture(frost_texture())
	for groups, show in SHOWS.items():
		acts: str = ", ".join(f"vec4({act.start}, {act.stop}, {act.burst}, {act.end})" for act in show.acts)
		accents: str = ", ".join(f"vec3{tuple(hex_floats(ACCENTS[act.row]))}" for act in show.acts)
		Mem.ctx.assets[ns].fragment_shaders[f"post/thaw_{groups}"] = FragmentShader(f"""{POST_SHADER_HEADER}
#include <minecraft:globals.glsl>
#include <{ns}:clock.glsl>

#define SEAT_TICK {SEAT_TICK}.0
#define REVEAL_TICK {REVEAL_TICK}.0
#define CUT_TICKS {CUT_TICKS}.0
#define FADE_TICK {show.fade}.0
#define END_TICK {show.end}.0
const vec4 ACTS[] = vec4[]({acts});
const vec3 ACCENTS[] = vec3[]({accents});
const float CREAKS[] = float[]({", ".join(f"{delay}.0" for delay in CRACK_DELAYS)});
{THAW_FSH}""")
		for part, start in PART_STARTS.items():
			timed_post_effect(
				thaw_effect_path(groups, part), f"{ns}:post/thaw_{groups}", {"ThawConfig": [post_uniform("Start", "float", float(start))]},
				inputs=[
					{"sampler_name": "Depth", "target": "minecraft:main", "use_depth_buffer": True},
					{"sampler_name": "Blur", "target": "blur", "bilinear": True},
					{"sampler_name": "Frost", "location": f"{ns}:competitive/frost", "width": FROST_SIZE[0], "height": FROST_SIZE[1]},
				],
				pre_passes=blur_passes(f"{ns}:post/copy"),
				targets=BLUR_TARGETS,
			)


def thaw_effect_path(groups: int, part: str) -> str:
	""" Path of a chain under the project namespace, `part` being a key of PART_STARTS.

	>>> thaw_effect_path(3, "show")
	'competitive/thaw_3_show'
	"""
	return f"competitive/thaw_{groups}_{part}"

