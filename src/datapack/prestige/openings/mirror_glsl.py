""" GLSL of the mirror: a picture torn in two, then level with a mirror. `floater`, `ROSE`, `SLAM_TICKS` and `TOUCH_TICK` come from `mirror.py`. """
# Constants
TORN_LENS: str = """
// What the lens leaves to the paint: the point it was given, how far that is from both halves, under 0 on one, and how far inside a piece of mirror.
vec2 whole;
float torn;
float piece;

mat2 turned(float angle) {
    return mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
}

// How far each half is from the middle, then how much it leans. They slip apart, and each heartbeat slams them closer, until they touch on the last one.
vec2 apart(float tick) {
    const vec2 HELD[] = vec2[](vec2(0.40, 0.17), vec2(0.29, 0.12), vec2(0.19, 0.08), vec2(0.10, 0.04), vec2(0.0));
    int next = 0;
    while (next < BEATS.length() && tick >= BEATS[next].x) next++;
    if (next == BEATS.length()) return vec2(0.0);

    float before = next == 0 ? REVEAL_TICK : BEATS[next - 1].x;
    float slam = clamp((tick - BEATS[next].x) / SLAM_TICKS + 1.0, 0.0, 1.0);
    vec2 slipped = HELD[next] * (1.0 + 0.30 * smoothstep(before + 2.0, BEATS[next].x - SLAM_TICKS, tick));
    float rebound = next == 0 ? 0.0 : 0.012 * exp(-(tick - before) / 2.5) * sin(2.6 * (tick - before));
    return mix(slipped, HELD[next + 1], slam * slam) + vec2(rebound, 0.0);
}

float broken(float at, float seed) {
    return mix(hash12(vec2(floor(at), seed)), hash12(vec2(floor(at) + 1.0, seed)), fract(at)) - 0.5;
}

// The tear, a broken line that goes down the middle of the hero, and strays from it above and under them: how far right of the middle it is at a height.
float tear(float y, float tick) {
    float blocks = 2.0 * HALF_VIEW * seen_at(floater(tick)).z;
    float up = y * blocks;
    return (0.14 + 0.80 * smoothstep(0.9, 3.2, abs(up))) * broken(2.7 * up + 40.0, 1.0) / blocks;
}

// The pieces of the mirror that float in the tear, each one showing a part of the hero: how far inside one the point is, 0 beside them, then what it shows.
vec3 mirror_piece(vec2 p, float gap, float tick) {
    float beat = 0.0;
    for (int i = 0; i < BEATS.length(); i++) beat += smoothstep(0.0, 6.0, tick - BEATS[i].x);
    for (float i = 0.0; i < 10.0; i++) {
        float seed = hash12(vec2(i, 21.0));
        vec2 middle = vec2(1.35 * gap * (hash12(vec2(i, 22.0)) - 0.5), 0.86 * ((i + seed) / 10.0 - 0.5));
        middle += 0.014 * vec2(sin(tick * 0.07 + 5.0 * seed), cos(tick * 0.06 + 9.0 * seed));
        vec2 off = turned(6.2831853 * seed + (seed - 0.5) * (0.10 * tick + 1.6 * beat)) * (p - middle);
        float size = (0.022 + 0.050 * hash12(vec2(i, 23.0))) * smoothstep(0.03, 0.24, gap);
        float inside = 1.0;
        for (float k = 0.0; k < 3.0; k++) {
            float angle = 2.0943951 * k + 0.8 * hash12(vec2(i, 30.0 + k));
            inside = min(inside, size * (0.55 + 0.9 * hash12(vec2(i, 40.0 + k))) - dot(off, vec2(cos(angle), sin(angle))));
        }
        if (inside > 0.0) {
            vec2 shown = seen_at(floater(tick) + vec3(0.0, 1.5 * hash12(vec2(i, 26.0)) - 0.65, 0.0)).xy;
            return vec3(inside, shown + vec2(-off.x, off.y));
        }
    }
    return vec3(0.0);
}

// Until the cut, two halves that slam together. Then the camera is level with a mirror, so that the top of the picture is its bottom upside down.
vec2 lens(vec2 p, float tick) {
    whole = p;
    torn = -1.0;
    piece = 0.0;
    if (tick >= IMPACT_TICK) return p;
    if (tick < ORBIT_TICK) {
        for (int i = 0; i < BEATS.length(); i++) p += 0.013 * hit(tick - BEATS[i].x, 7.0) * vec2(sin(tick * 7.3), cos(tick * 6.1));
        whole = p;
        vec2 held = apart(tick);
        vec2 pull = vec2(held.x, 0.34 * held.x);
        vec2 left = turned(-held.y) * (p + pull);
        vec2 right = turned(held.y) * (p - pull);
        float from_left = left.x - tear(left.y, tick);
        float from_right = tear(right.y, tick) - right.x;
        torn = min(from_left, from_right);
        if (torn > 0.0) {
            vec3 found = mirror_piece(p, held.x, tick);
            piece = found.x;
            if (piece > 0.0) return found.yz;
        }
        return from_left < from_right ? left : right;
    }

    float touched = tick - TOUCH_TICK;
    float ripple = hit(touched, 30.0) * sin(abs(p.x) * 44.0 - touched * 0.8) * exp(-abs(p.x) * 2.2);
    return vec2(p.x, -abs(p.y + 0.016 * ripple));
}
"""

SEAM_PAINT: str = """
// What holds the halves together: threads from one side of the body to the other, tighter and brighter on each heartbeat.
float threads(vec2 held, float beat, float tick) {
    float feet = seen_at(floater(tick) - vec3(0.0, 0.9, 0.0)).y;
    float head = seen_at(floater(tick) + vec3(0.0, 0.75, 0.0)).y;
    float part = whole.x / held.x;
    float light = 0.0;
    for (float i = 0.0; i < 10.0; i++) {
        float seed = hash12(vec2(i, 4.0));
        float level = mix(feet, head, (i + seed) / 10.0) + 0.34 * held.x * part;
        float slack = 0.16 * held.x * sin(tick * (0.30 + 0.4 * seed) + 40.0 * seed) * cos(1.5707963 * part);
        light += (0.0008 + 0.0022 * beat) / (abs(whole.y - level - slack) + 0.0014) * (0.35 + 0.65 * abs(part)) * (0.4 + seed);
    }
    return min(light, 3.0);
}

// Splinters that a slam throws out of the tear, on both sides.
float splinters(float gap, float tick) {
    float light = 0.0;
    float row = (whole.y + 0.5) * 38.0;
    for (int i = 0; i < BEATS.length(); i++) {
        float since = tick - BEATS[i].x;
        if (since < 0.0 || since > 13.0) continue;
        float seed = hash12(vec2(floor(row), float(i) + (whole.x < 0.0 ? 11.0 : 17.0)));
        vec2 off = vec2(abs(whole.x) - gap - since * (0.010 + 0.055 * seed * seed), (fract(row) - 0.5) / 38.0);
        light += step(0.35, seed) * smoothstep(0.0075, 0.0025, abs(off.x) * (0.4 + seed) + abs(off.y)) * smoothstep(13.0, 5.0, since);
    }
    return light;
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 glow = mix(ROSE, vec3(1.0), 0.45);
    if (tick >= ORBIT_TICK) {
        // Both lobbies fade behind the heroes and their reflections
        vec3 heart = floater(tick);
        float close = 1.0 - smoothstep(1.3, 2.3, from_row(eye + ray * depth, heart));
        color *= mix(vec3(0.36, 0.25, 0.30), vec3(1.0), close);
        vec2 gap = p - seen_at(heart).xy;
        color += glow * 0.012 / (dot(gap, gap) + 0.05) * (1.0 - 0.8 * close);

        // The mirror is a thread of light on the horizon, which takes them in
        float line = abs(whole.y);
        float merged = smoothstep(TOUCH_TICK, IMPLODE_TICK, tick);
        float flash = hit(tick - TOUCH_TICK, 16.0);
        float sheet = (0.30 + 0.9 * merged + 1.4 * flash) * exp(-line * 150.0) + (0.10 + 0.35 * merged + 0.8 * flash) * exp(-line * 14.0);
        return color + glow * (sheet * exp(-abs(whole.x) * 1.4) + 0.030 * (flash + 0.8 * merged) / (dot(whole, whole) + 0.03));
    }

    vec2 held = apart(tick);
    float beat = 0.0;
    for (int i = 0; i < BEATS.length(); i++) beat += hit(tick - BEATS[i].x, 9.0);
    float shown = smoothstep(REVEAL_TICK, REVEAL_TICK + 8.0, tick);
    if (piece > 0.0) {
        color = color * 1.1 + glow * (0.05 + 0.8 * exp(-piece * 330.0));
    } else if (torn > 0.0) {
        float mist = tiledFbm(vec2(whole.x * 5.0 + 30.0, whole.y * 3.0 + 60.0 - tick * 0.05), vec2(256.0), 0.0, 5);
        color = glow * (0.20 * exp(-torn * 15.0) + (0.55 + 1.6 * beat) * mist * mist * mist + threads(held, beat, tick)) * shown;
    }

    // Both edges burn, then the tear flashes as it closes
    color += glow * (0.7 + 1.6 * beat) * exp(-abs(torn) * 170.0) * smoothstep(0.0, 0.02, held.x) * shown;
    color += (glow + 0.3) * splinters(held.x, tick) * 1.3;
    float joined = hit(tick - BEATS[3].x, 13.0);
    float seam = abs(whole.x - tear(whole.y, tick));
    return color + glow * joined * (2.2 * exp(-seam * 100.0) + 0.6 * exp(-seam * 9.0) + 0.06 / (dot(whole, whole) + 0.05));
}
"""

