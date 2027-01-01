""" The part of `core/text` that moves the dialogue box, at the frame rate of the player: the server only says what goes on, and since when.

It tells the pictures of a dialogue by their colour (see Motion), and the sky and the border of the box by their alpha.
"""
# Imports
from collections.abc import Iterable

from .layout import (
	BOX,
	BOX_HEIGHT,
	BOX_WIDTH,
	CLOCK_TICKS,
	CLOSE_TICKS,
	FACE,
	FACE_INSIDE,
	LOOP_TICKS,
	MOTION_GREEN,
	MOTION_RED,
	OPEN_TICKS,
	TURN_TICKS,
	Motion,
)
from .panel import HEAT_ALPHA, INSIDE_ALPHA, LINE_ALPHA, SKY_ALPHA, Meteor, dust, meteors, turn_meteors


# Functions
def vec(*values: float) -> str:
	return f"vec{len(values)}({', '.join(f'{value:.4f}' for value in values)})"


def array(name: str, rows: Iterable[tuple[float, ...]]) -> str:
	vectors: list[str] = [vec(*row) for row in rows]
	kind: str = f"{vectors[0].split('(')[0]}[]"
	return f"const {kind} {name} = {kind}({', '.join(vectors)});"


def meteor_arrays(name: str, shooting: list[Meteor]) -> str:
	return "\n".join((
		array(f"{name}_PATHS", [(m.x, m.y, m.speed, m.start) for m in shooting]),
		array(f"{name}_LOOKS", [(m.tail, m.life, m.light) for m in shooting]),
	))


# Constants
MOTIONS_GLSL: str = "\n" + "\n".join((
	*(f"const int {motion.name} = {MOTION_GREEN + motion};" for motion in Motion),
	f"""
bool in_dialogue(ivec3 code) {{
    return code.r == {MOTION_RED} && code.g >= {MOTION_GREEN} && code.g < {MOTION_GREEN + len(Motion)};
}}

// A wave that goes up and down `times` times in a loop of the box.
float dialogue_wave(float times) {{
    return sin({2 * 3.14159265 / LOOP_TICKS:.8f} * times * mod(GameTime * 24000.0, {LOOP_TICKS}.0));
}}
""",
))

DIALOGUE_MOVE_GLSL: str = MOTIONS_GLSL + """
// Pixels an arrow or a point is moved by.
vec3 dialogue_move(ivec3 code) {
    if (!in_dialogue(code)) return vec3(0.0);
    return vec3(code.g == NUDGE ? dialogue_wave(11.0) : 0.0, code.g == BOB ? dialogue_wave(13.0) : 0.0, 0.0);
}
"""

DIALOGUE_GLSL: str = f"""
#if !defined(AFFECTED_BY_FOG_AND_LIGHT) && !defined(IS_GRAYSCALE)
{MOTIONS_GLSL}
const float LOOP = {LOOP_TICKS}.0;
const float CLOCK = {CLOCK_TICKS}.0;
const float OPEN_TICKS = {OPEN_TICKS}.0;
const float TURN_TICKS = {TURN_TICKS}.0;
const float CLOSE_TICKS = {CLOSE_TICKS}.0;

const vec2 BOX_CANVAS = {vec(BOX.width, BOX.height)};
const ivec2 BOX_CORNER = ivec2({-BOX.x}, {-BOX.y});
const ivec2 BOX_SIZE = ivec2({BOX_WIDTH}, {BOX_HEIGHT});
const vec2 FACE_CANVAS = {vec(FACE.width, FACE.height)};
const vec2 FACE_INSIDE = {vec(*FACE_INSIDE)};

const int SKY = {SKY_ALPHA};
const int LINE = {LINE_ALPHA};
const int INSIDE = {INSIDE_ALPHA};
const int PALETTE = {HEAT_ALPHA};
{array("ORBITS", [(orbit.radius, orbit.phase, orbit.grains, orbit.steps) for orbit in dust()])}
{meteor_arrays("METEOR", meteors())}
{meteor_arrays("TURN", turn_meteors())}
""" + """
const float TAU = 6.28318531;

// The colours of the border, which the picture of a box holds in its first pixels.
vec3 HEAT[4];

// The light of the border, from 0 to 1.
vec3 heat(float level) {
    float x = clamp(level, 0.0, 1.0) * 3.0;
    int index = min(int(x), 2);
    return mix(HEAT[index], HEAT[index + 1], x - float(index));
}

// The grains of an orbit that cross a pixel, each one lighting it little by little and leaving a short trail.
float grains(vec2 place, vec4 orbit, float time) {
    vec2 center = vec2(BOX_SIZE) / 2.0;
    float angle = atan((place.y - center.y) / 0.3, place.x - center.x);
    vec2 nearest = center + orbit.x * vec2(cos(angle), 0.3 * sin(angle));
    if (floor(nearest + 0.5) != place) return 0.0;

    float apart = TAU / orbit.z * orbit.x;
    float behind = mod((orbit.y + TAU * orbit.w * time / LOOP / orbit.z - angle) * orbit.x, apart);
    return max(max(0.33 - 0.0615 * behind, 0.33 * (behind - apart + 1.0)), 0.0);
}

// A shooting star far away, one pixel down for two to the left: path is x, y, speed and start, look is tail, life and light.
vec3 meteor(vec3 color, ivec2 place, vec4 path, vec3 look, float age) {
    int along = int(path.x) - place.x;
    if (age > look.y + 0.7 || along < 0 || place.y != int(path.y) + along / 2) return color;

    float behind = age * path.z - float(along);
    if (behind < -1.0 || behind > look.x + 1.0) return color;

    float shine = look.z * pow(max(sin(TAU / 2.0 * (age + 0.7) / (look.y + 1.4)), 0.0), 0.6);
    vec3 light = behind < 1.0 ? vec3(1.0) : mix(HEAT[3], HEAT[1], min(behind / look.x, 1.0));
    return mix(color, light, shine * min(1.0 + behind, 1.0) * (1.0 - 0.8 * max(behind, 0.0) / (look.x + 1.0)));
}

vec3 sky(vec3 color, ivec2 place, float time, bool turning, float age) {
    for (int i = 0; i < ORBITS.length(); i++) color = mix(color, HEAT[1], grains(vec2(place), ORBITS[i], time));
    for (int i = 0; i < METEOR_PATHS.length(); i++) color = meteor(color, place, METEOR_PATHS[i], METEOR_LOOKS[i], mod(time - METEOR_PATHS[i].w, LOOP));
    if (!turning) return color;

    for (int i = 0; i < TURN_PATHS.length(); i++) {
        if (age >= TURN_PATHS[i].w) color = meteor(color, place, TURN_PATHS[i], TURN_LOOKS[i], age - TURN_PATHS[i].w);
    }
    return color;
}

// How bright a pixel of the border is: two lights opposite each other go around it once in a loop. Its side is 1 on the line, 2 inside.
float glow(ivec2 place, int side, float time) {
    ivec2 far = BOX_SIZE - 1 - side;
    ivec2 sides = BOX_SIZE - 3;
    int run = 2 * sides.x + sides.y + BOX_SIZE.y - 2 - place.y;
    if (place.y == side) run = place.x - 1;
    else if (place.x == far.x) run = sides.x + place.y - 1;
    else if (place.y == far.y) run = sides.x + sides.y + BOX_SIZE.x - 2 - place.x;

    float around = float(2 * (sides.x + sides.y));
    float behind = mod(around * time / LOOP - float(run), around / 2.0);
    float trail = max(exp(-behind / 55.0), exp((behind - around / 2.0) / 5.0));
    return 0.24 + 0.08 * sin(TAU * (5.0 * float(run) / around - 2.0 * time / LOOP)) + 0.72 * trail;
}

// Where a pixel of the box comes from while its centre swallows it, 1 being fully open: the closer to the centre, the more it shrinks and turns.
vec2 twist(vec2 place, float opened) {
    vec2 center = vec2(BOX_CORNER) + vec2(BOX_SIZE) / 2.0;
    vec2 away = place - center;
    float far = length(away) + 0.0001;
    float reach = far / max(pow(opened, 1.0 + 14.0 / (far + 14.0)), 0.001);
    float angle = atan(away.y, away.x) - (1.0 - opened) * 3.2 * exp(-far / 60.0);
    return center + reach * vec2(cos(angle), sin(angle));
}

// The box, its character and its name, from the picture that holds them at rest.
vec4 dialogue_box(int motion, float time, float age) {
    vec2 place = glyphCorner * BOX_CANVAS;
    ivec2 page = ivec2(round(texCoord0 * 256.0 - place));
    for (int i = 0; i < 4; i++) HEAT[i] = texelFetch(Sampler0, page + ivec2(i, 0), 0).rgb;
    if (motion == OPEN) place = twist(place, smoothstep(0.0, OPEN_TICKS, age));
    if (motion == CLOSE) place = twist(place, 1.0 - smoothstep(0.0, CLOSE_TICKS, age));
    if (any(lessThan(place, vec2(0.0))) || any(greaterThanEqual(place, BOX_CANVAS))) return vec4(0.0);

    vec4 texel = texelFetch(Sampler0, page + ivec2(place), 0);
    ivec2 pixel = ivec2(place) - BOX_CORNER;
    int kind = int(texel.a * 255.0 + 0.5);
    if (kind == PALETTE) return vec4(0.0);
    if (kind == SKY) return vec4(sky(texel.rgb, pixel, time, motion == TURN, age), 1.0);
    if (kind != LINE && kind != INSIDE) return texel;

    // A new page flashes, and sends each light to the place of the other one
    bool turning = motion == TURN;
    float light = glow(pixel, kind == LINE ? 1 : 2, turning ? time + LOOP / 2.0 * smoothstep(0.0, TURN_TICKS, age) : time);
    if (motion == CLOSE) light += min(age, 1.0);
    if (kind == INSIDE) return vec4(heat(0.8 * (min(light, 1.0) - 0.3)), 1.0);

    float flash = turning ? 0.86 * exp(-0.28 * age) * max(1.0 - age / TURN_TICKS, 0.0) : 0.0;
    return vec4(mix(heat(light), HEAT[3], flash), 1.0);
}

vec4 dialogue(ivec3 code) {
    float time = mod(GameTime * 24000.0, LOOP);
    if (code.g < NOD) {
        // The clock of a player can be a little late on the server's, which says when things started
        float age = mod(GameTime * 24000.0 - float(code.b), CLOCK);
        return dialogue_box(code.g, time, age > CLOCK - 12.0 ? 0.0 : age);
    }
    if (code.g != NOD) return texture(Sampler0, texCoord0);

    // A talking head goes up and down behind its frame
    vec2 place = glyphCorner * FACE_CANVAS;
    ivec2 page = ivec2(round(texCoord0 * 256.0 - place));
    if (all(greaterThanEqual(place, FACE_INSIDE.xx)) && all(lessThan(place, FACE_INSIDE.yy))) {
        place.y = clamp(place.y + 1.3 * dialogue_wave(23.0), FACE_INSIDE.x, FACE_INSIDE.y - 0.01);
    }
    return texelFetch(Sampler0, page + ivec2(place), 0);
}
#endif
"""

