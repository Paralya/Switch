""" Pieces of GLSL that several openings draw with. """
# Constants
MOTES_GLSL: str = """
// Motes in the air, on three cylinders around the camera, hidden by what stands in front of them.
// `climb` is how many blocks they have risen, `share` how many places hold one, and a `size` longer one way than the other makes streaks of them.
float motes(vec3 way, float far, float climb, float share, vec2 size) {
    float light = 0.0;
    float wide = max(length(way.xz), 0.05);
    for (float i = 0.0; i < 3.0; i++) {
        float radius = 3.2 * pow(1.9, i);
        if (radius > far * wide) break;

        float columns = 7.0 + 5.0 * i;
        vec2 at = vec2(atan(way.x, way.z) * columns, eye.y + way.y / wide * radius - climb * (1.0 + 0.3 * i));
        at.x += 0.22 * sin(at.y * 1.7 + 2.0 * i);
        vec2 cell = floor(at);
        if (hash12(cell + 3.0 * i) > share) continue;

        vec2 off = (fract(at) - 0.2 - 0.6 * vec2(hash12(cell + 7.0 + i), hash12(cell + 31.0 + i))) * vec2(radius / columns, 1.0) / size;
        light += smoothstep(0.060, 0.012, length(off)) * (0.4 + 0.6 * hash12(cell + 53.0));
    }
    return light;
}
"""

FLAME_GLSL: str = """
// A point of the picture seen from the middle of a hero, in blocks, on the upright plane they stand in, then how much shows there of what burns around them.
vec3 beside(vec2 p, vec3 heart, float depth) {
    vec3 seen = seen_at(heart);
    float shown = mix(0.18, 1.0, smoothstep(seen.z + 0.2, seen.z + 0.9, depth)) * step(seen.z - 1.2, depth);
    return vec3((p - seen.xy) * 2.0 * HALF_VIEW * seen.z, shown);
}

// The flame around a hero: how bright it is at a point, in blocks from the middle of their body. It clings to them, brighter on its edge,
// and its tongues run up to a point above their head.
float flame(vec2 at, float tick) {
    if (abs(at.x) > 2.4 || at.y < -2.0 || at.y > 3.6) return 0.0;
    float over = at.y - clamp(at.y, -0.80, 0.45);
    vec2 off = vec2(max(abs(at.x) * (1.0 + 0.55 * max(over, 0.0)) - 0.26, 0.0) / 0.62, over / (over > 0.0 ? 1.9 : 0.42));
    float lick = tiledFbm(vec2(at.x * 3.2 + 0.25 * sin(at.y * 2.0 + tick * 0.11) + 40.0, at.y * 0.85 - tick * 0.19), vec2(256.0), 0.0, 4);
    float reach = 0.22 + 1.25 * smoothstep(0.28, 0.74, lick);
    float heat = 1.0 - length(off) / reach;
    float body = smoothstep(0.0, 0.16, heat);
    return body * (mix(1.15, 0.22, smoothstep(0.10, 0.80, heat)) + 1.3 * lick * lick * lick) + 0.20 * exp(-2.6 * max(length(off) - reach, 0.0));
}
"""

