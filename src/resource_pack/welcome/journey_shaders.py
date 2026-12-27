""" Shaders of the journey: the cube turns between two worlds and opens on the next one, then the lobby shows through the letters of SWITCH.

The server only says when it starts. A pass of three pixels finds out the rest, and remembers it from one frame to the next:
the camera has reached the next place when it jumps, and the cube of the choice, as the screen shows it, tells the field of view and the language.
"""
# Constants
MEMORY_GLSL: str = """
// The lobby where the journey starts is place 0, then come six worlds, and the lobby again
#define LOBBY 7.0
#define GONE 8.0
#define HOME_RADIUS 250.0
#define JUMP_BLOCKS 500.0

struct Memory {
    float place;
    float language;
    float tick;
    float focal;
};

vec2 split(float value) {
    float high = floor(value / 256.0);
    return vec2(high, floor(value) - 256.0 * high) / 255.0;
}

float joined(vec2 bytes) {
    bytes = floor(bytes * 255.0 + 0.5);
    return bytes.x * 256.0 + bytes.y;
}

Memory recalled(sampler2D memory) {
    vec4 shown = texelFetch(memory, ivec2(2, 0), 0);
    float reached = floor(texelFetch(memory, ivec2(1, 0), 0).a * 255.0 + 0.5) - 1.0;
    float language = floor(reached / 16.0);
    return Memory(reached - 16.0 * language, language, joined(shown.rg) / 64.0, joined(shown.ba) / 32767.0);
}
"""

REMEMBER_FSH: str = """
uniform sampler2D MemorySampler;
uniform sampler2D InSampler;
uniform sampler2D DepthSampler;

bool is_home(vec2 at) {
    return max(abs(at.x), abs(at.y)) < HOME_RADIUS;
}

// Half of the width of the cube on the screen, in screen heights
float half_cube() {
    float near = 0.0;
    float far = 0.5 * ScreenSize.x / ScreenSize.y;
    for (int i = 0; i < 12; i++) {
        float middle = 0.5 * (near + far);
        float depth = texture(DepthSampler, vec2(0.5 + middle * ScreenSize.y / ScreenSize.x, 0.5)).r;
        if (0.05 / max(depth, 1.0e-6) < 4.0) near = middle;
        else far = middle;
    }
    return near;
}

void main() {
    vec4 last = texelFetch(MemorySampler, ivec2(0, 0), 0);
    vec4 jump = texelFetch(MemorySampler, ivec2(1, 0), 0);
    Memory memory = recalled(MemorySampler);
    vec2 here = vec2(CameraBlockPos.xz);
    vec2 before = vec2(joined(last.rg), joined(last.ba)) - 32768.0;

    bool is_first = jump.a == 0.0;
    bool jumps = !is_first && distance(here, before) > JUMP_BLOCKS;
    vec3 since = is_first || jumps ? clock_pack_time(GameTime) : jump.rgb;
    if (is_first) memory = Memory(is_home(here) ? 0.0 : 2.0, 0.0, is_home(here) ? 0.0 : LAND_TICKS, FOCAL);
    if (jumps) {
        memory.place = memory.place >= LOBBY ? GONE : is_home(here) ? LOBBY : memory.place + 1.0;
        memory.tick = 0.0;
    }

    // The game sets the clock back when the server is slow: what has been shown stays shown
    memory.tick = min(max(memory.tick, clock_elapsed(vec4(since, CLOCK_RUNNING), GameTime)), 1000.0);

    if (memory.place == 0.0 && memory.tick > TURNED_TICK && memory.tick < TAKE_TICK) {
        float focal = half_cube() * (FRONT - BORDER) / (8.0 + BORDER);
        // The server may have taken the cube away already, on a client whose clock is late
        if (focal > 0.2 && focal < 2.0) {
            vec3 window = texture(InSampler, vec2(0.5)).rgb;
            memory.focal = focal;
            memory.language = float(window.r > window.b);
        }
    }

    int pixel = int(gl_FragCoord.x);
    if (pixel == 0) fragColor = vec4(split(here.x + 32768.0), split(here.y + 32768.0));
    else if (pixel == 1) fragColor = vec4(since, (memory.place + 16.0 * memory.language + 1.0) / 255.0);
    else fragColor = vec4(split(memory.tick * 64.0), split(memory.focal * 32767.0));
}
"""

KEEP_FSH: str = """
uniform sampler2D MemorySampler;
uniform sampler2D InSampler;

void main() {
    Memory memory = recalled(MemorySampler);
    if (memory.place > 0.0 || memory.tick < TAKE_TICK + 1.0) discard;
    fragColor = texture(InSampler, texCoord);
}
"""
""" Keeps the picture of the lobby once the cube of the choice has left it: the cube turns there between two worlds. """

JOURNEY_FSH: str = """
uniform sampler2D MemorySampler;
uniform sampler2D InSampler;
uniform sampler2D LobbySampler;
uniform sampler2D CubeSampler;

#define aspect (ScreenSize.x / ScreenSize.y)
#define PI 3.14159265
#define SAMPLES 4
const vec2 INSIDE_PIXEL[SAMPLES] = vec2[SAMPLES](vec2(-0.125, -0.375), vec2(0.375, -0.125), vec2(0.125, 0.375), vec2(-0.375, 0.125));

float ramp(float from, float to, float x) {
    return clamp((x - from) / (to - from), 0.0, 1.0);
}

float eased(float x) {
    return x * x * (3.0 - 2.0 * x);
}

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

// The light of the game, `shine` being the share of it that comes from the block itself.
vec3 shaded(vec3 color, vec3 normal, float shine) {
    float light = 0.4 + 0.6 * (max(0.0, dot(LIGHT_A, normal)) + max(0.0, dot(LIGHT_B, normal)));
    return color * mix(min(light, 1.0), 1.0, shine);
}

vec4 texel_of(int picture, vec2 cell) {
    return texelFetch(CubeSampler, ivec2(cell) + ivec2(16 * picture, 0), 0);
}

// Height of a pixel over its face. The pixels of the window sink one by one, from the middle outwards, and leave a hole without a floor.
float height_of(vec4 texel, vec2 cell, float open) {
    float height = floor(texel.a * 2.0 + 0.5) - 1.0;
    vec2 inset = min(cell, 15.0 - cell);
    if (min(inset.x, inset.y) < EDGE || max(inset.x, inset.y) < CORNER) return height;
    float sunk = (open - 0.08 * length(cell - 7.5) - 0.18 * hash(cell)) / 0.12;
    return sunk >= 1.0 ? -1.0e6 : mix(height, -1.0, max(sunk, 0.0));
}

// The face in front of the eyes, `away` pixels from them. The world shows through its holes.
vec3 front_face(vec2 p, int picture, float away, float focal, float open, vec3 room, vec3 world) {
    vec2 slope = p / focal;
    float outside = max(abs(slope.x), abs(slope.y));
    if (outside * (away - BORDER) > 8.0 + BORDER) return room;
    if (outside * away > 8.0 - BORDER) return INK;

    float height = picture == SIDE ? 0.0 : 1.0;
    vec2 way = vec2(slope.x, -slope.y) + 1.0e-6;
    vec2 at = 8.0 + way * (away - height);
    vec2 cell = floor(at);
    vec4 texel = texel_of(picture, cell);
    float level = height_of(texel, cell, open);
    for (int i = 0; i < 10; i++) {
        vec2 edges = (cell + step(0.0, way) - at) / way;
        float next = height - min(edges.x, edges.y);
        bool is_wood = texel.a > 0.25 && texel.a < 0.75;
        if (level >= next) return shaded(texel.rgb, vec3(0.0, 0.0, 1.0), is_wood ? WOOD_SHINE : 1.0);
        if (next < -1.0) return world;

        bool is_sideways = edges.x < edges.y;
        at += way * (height - next);
        height = next;
        cell += is_sideways ? vec2(sign(way.x), 0.0) : vec2(0.0, sign(way.y));
        if (max(abs(cell.x - 7.5), abs(cell.y - 7.5)) > 8.0) return INK;

        texel = texel_of(picture, cell);
        level = height_of(texel, cell, open);
        if (level <= height) continue;
        if (texel.a > 0.75) return mix(NIGHT, GLOWS[picture - FRENCH], level - height < 1.0 ? WALL_SHADES.x : WALL_SHADES.y);
        return shaded(texel.rgb, is_sideways ? vec3(-sign(way.x), 0.0, 0.0) : vec3(0.0, sign(way.y), 0.0), WOOD_SHINE);
    }
    return world;
}

// The closed cube, turned.
vec3 whole_cube(vec2 p, float away, float focal, mat3 turned, vec3 room) {
    vec3 ray = vec3(p, -focal) * turned + 1.0e-6;
    vec3 eye = vec3(0.0, 0.0, away + 8.0) * turned;
    vec3 seen = -sign(ray);
    vec3 enter = (seen * (8.0 + BORDER) - eye) / ray;
    vec3 leave = (-seen * (8.0 + BORDER) - eye) / ray;
    float met = max(enter.x, max(enter.y, enter.z));
    if (met > min(leave.x, min(leave.y, leave.z))) return room;

    vec3 axis = met == enter.x ? vec3(1.0, 0.0, 0.0) : met == enter.y ? vec3(0.0, 1.0, 0.0) : vec3(0.0, 0.0, 1.0);
    vec3 at = eye + ray * dot(axis, (seen * 8.0 - eye) / ray);
    vec2 place = axis.x > 0.0 ? vec2(-seen.x * at.z, -at.y) : axis.y > 0.0 ? vec2(at.x, seen.y * at.z) : vec2(seen.z * at.x, -at.y);
    if (max(abs(place.x), abs(place.y)) > 8.0 - BORDER) return INK;
    return shaded(texel_of(axis.y > 0.0 ? TOP : SIDE, floor(place + 8.0)).rgb, turned * (axis * seen), WOOD_SHINE);
}

// The cube between two worlds: the face of the language opens on the first one, and a quarter of a turn brings the next faces.
vec3 cube(vec2 p, Memory memory, vec3 world) {
    float tick = memory.tick;
    bool is_departure = memory.place == 0.0;
    bool leaves = memory.place > 0.0 && tick >= LAND_TICKS;
    bool speaks = is_departure || memory.place == 1.0 && !leaves;
    vec3 room = is_departure ? world * mix(1.0, ROOM_LIGHT, ramp(TAKE_TICK, CLICK_TICKS, tick)) : ROOM_LIGHT * texture(LobbySampler, texCoord).rgb;
    vec3 light = leaves ? world : memory.place == LOBBY ? vec3(0.0) : world * ramp(12.0, 17.0, tick);

    // As close as this, the edge of the window is out of the screen
    float inside = 2.0 * memory.focal * (aspect > 1.0 ? min(7.0 / aspect, 5.0) : min(7.0, 5.0 / aspect));
    float away = REST;
    float open = 0.0;
    float turn = 1.0;
    if (is_departure) {
        away = FRONT;
    } else if (leaves) {
        open = 1.0 - ramp(LAND_TICKS + LIVE_TICKS, LAND_TICKS + LIVE_TICKS + LEAVE_TICKS - 1.0, tick);
        away = inside * pow(REST / inside, 1.0 - open * open);
    } else {
        float dive = ramp(speaks ? 7.0 : 11.0, LAND_TICKS, tick);
        if (speaks) away = mix(FRONT, REST, eased(ramp(0.0, 7.0, tick)));
        else turn = eased(ramp(1.0, 12.0, tick));
        open = speaks ? ramp(4.0, 21.0, tick) : ramp(11.0, 22.0, tick);
        away *= pow(inside / away, dive * dive);
    }

    // It goes a little too far, then comes back
    float left = turn - 1.0;
    float yaw = -0.5 * PI * left * left * (2.4 * left + 1.4);
    float lean = 0.34 * sin(PI * turn);
    mat3 turned = mat3(1.0, 0.0, 0.0, 0.0, cos(lean), sin(lean), 0.0, -sin(lean), cos(lean))
        * mat3(cos(yaw), 0.0, -sin(yaw), 0.0, 1.0, 0.0, sin(yaw), 0.0, cos(yaw));
    int picture = speaks ? FRENCH + int(memory.language) : SIDE;

    vec3 color = vec3(0.0);
    for (int i = 0; i < SAMPLES; i++) {
        vec2 at = p + INSIDE_PIXEL[i] / ScreenSize.y;
        color += turn < 1.0
            ? whole_cube(at, away, memory.focal, turned, room)
            : front_face(at, picture, away, memory.focal, open, room, light);
    }
    return color / float(SAMPLES);
}

// Whether the word is open at a place, in its pixels from its top left.
bool is_open(vec2 place, float tick) {
    vec2 cell = floor(place);
    if (min(cell.x, cell.y) < 0.0 || cell.x >= WORD.x || cell.y >= WORD.y) return false;
    int letter = int(texelFetch(CubeSampler, ivec2(cell) + ivec2(0, 16), 0).r * 255.0 + 0.5) - 1;
    return letter >= 0 && tick >= LETTERS[letter] + 4.0 * hash(cell);
}

// The lobby through the letters, whose pixels open one by one. They grow until the screen is inside the stem of the T.
// Parts of the lobby are as black as the screen around them, so a glow and a thin line show the letters until then.
vec3 finale(vec2 p, float tick, vec3 lobby) {
    float size = min(0.66 * aspect, 1.3) / WORD.x;
    float grown = ramp(GROW_TICK, WELCOME_TICK, tick);
    float zoom = pow(1.2 * max(0.5 * aspect, 0.25) / size, grown * grown);
    vec2 center = (STEM - 0.5 * WORD) * size * (1.0 - eased(grown));

    vec3 inside = mix(LETTER_GLOW + (1.0 - LETTER_GLOW) * pow(lobby, vec3(0.8)), lobby, eased(grown));
    vec3 edge = mix(CREAM, lobby, eased(grown));
    vec2 line = vec2(LETTER_LINE / (size * zoom), 0.0);
    vec3 color = vec3(0.0);
    for (int i = 0; i < SAMPLES; i++) {
        vec2 at = p + INSIDE_PIXEL[i] / ScreenSize.y;
        vec2 place = STEM + (vec2(at.x, -at.y) - center) / (size * zoom);
        if (!is_open(place, tick)) continue;
        bool is_inside = is_open(place + line.xy, tick) && is_open(place - line.xy, tick)
            && is_open(place + line.yx, tick) && is_open(place - line.yx, tick);
        color += (is_inside ? inside : edge) / float(SAMPLES);
    }
    return mix(color, lobby, step(1.0, grown)) * (1.0 - ramp(FADE_TICK, FADE_TICK + BEAT_TICKS, tick));
}

void main() {
    Memory memory = recalled(MemorySampler);
    vec3 color = texture(InSampler, texCoord).rgb;
    vec2 p = (texCoord - 0.5) * vec2(aspect, 1.0);

    if (memory.place >= GONE) color = vec3(0.0);
    else if (memory.place == 0.0 && memory.tick < TAKE_TICK) color *= step(abs(p.y), 0.5 - BAND_HEIGHT * (1.0 - eased(ramp(0.0, 9.0, memory.tick))));
    else if (memory.place == LOBBY && memory.tick >= LAND_TICKS) color = finale(p, LOBBY_TICK + memory.tick, color);
    else if (memory.place == 0.0 || memory.tick < LAND_TICKS || memory.tick >= LAND_TICKS + LIVE_TICKS) color = cube(p, memory, color);
    fragColor = vec4(color, 1.0);
}
"""

