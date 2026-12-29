""" GLSL of the depths: the water the heroes swim in, then the splash of the impact. What it does not declare comes from `depths.py`. """
# Constants
WET_LENS: str = """
// A drop that the splash has left on the screen, if one covers this point: how it bends the picture, and how much it shines there.
vec3 drops(vec2 p, float tick) {
    float since = tick - IMPACT_TICK;
    vec3 found = vec3(0.0);
    for (float i = 0.0; i < 2.0; i++) {
        float cells = 4.5 + 5.5 * i;
        vec2 at = p * cells + 40.0 + 20.0 * i;
        float slid = hash12(vec2(floor(at.x), 3.0 + i));
        at.y += since * (0.004 + 0.075 * slid * slid * slid);
        vec2 cell = floor(at);
        float seed = hash12(cell + 60.0 * i);
        if (seed > 0.42) continue;

        vec2 off = fract(at) - 0.5 - 0.28 * (vec2(hash12(cell + 5.0), hash12(cell + 9.0)) - 0.5);
        float size = (0.13 + 0.50 * seed) * smoothstep(0.0, 5.0, since - 6.0 * slid) * smoothstep(DRY_TICK, DRY_TICK - 70.0 * (0.3 + slid), tick);
        off.y *= 0.84;
        float inside = smoothstep(size, 0.72 * size, length(off));
        found.xy -= off / cells * inside * 1.8;
        found.z += inside * smoothstep(0.34 * size, 0.08 * size, length(off - vec2(-0.32, 0.38) * size));
    }
    return found;
}

// The water sways the picture, and the sphere of each heartbeat bends it. The camera then banks into the turn it takes as the swimmer goes past it.
vec2 lens(vec2 p, float tick) {
    if (tick >= IMPACT_TICK) return tick < DRY_TICK ? p + drops(p, tick).xy : p;
    vec2 swayed = p + 0.0032 * vec2(sin(p.y * 13.0 + tick * 0.20), cos(p.x * 11.0 + tick * 0.16));
    if (tick >= ORBIT_TICK) {
        float bank = 0.13 * sin(3.1415927 * clamp((tick - ORBIT_TICK) / 40.0, 0.0, 2.0)) + 0.012 * sin(tick * 0.19);
        return 0.94 * mat2(cos(bank), -sin(bank), sin(bank), cos(bank)) * swayed;
    }

    vec3 way = normalize(ahead + 2.0 * HALF_VIEW * (right * p.x + above * p.y));
    vec2 off = p - seen_at(swimmer(tick)).xy;
    float bent = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        vec2 edge = call(i, way, tick) / vec2(0.32, 1.0);
        bent += edge.y * edge.x * exp(-edge.x * edge.x);
    }
    return swayed - off / max(length(off), 0.05) * 0.060 * bent;
}
"""

WATER_PAINT: str = """
float thread(vec2 at) {
    return 1.0 - abs(2.0 * tiledNoise(at, vec2(256.0)) - 1.0);
}

// The threads of light that waves draw on what lies under them: where the ridges of two moving sheets meet.
float caustic(vec2 at, float tick) {
    vec2 bent = at + 0.35 * vec2(sin(at.y * 1.7 + tick * 0.05), cos(at.x * 1.9 - tick * 0.04));
    float light = min(thread(bent + tick * vec2(0.021, 0.013) + 90.0), thread(bent * 1.31 - tick * vec2(0.017, 0.022) + 120.0));
    return pow(light, 5.0);
}

// Shafts of light falling from the surface, which open as they go down.
float shafts(vec2 p, vec3 above_them, float tick) {
    vec2 sun = seen_at(above_them).xy;
    vec2 down = p - sun;
    float fan = down.x / max(-down.y, 0.25) * (2.0 + length(sun));
    float light = tiledNoise(vec2(fan * 2.6 + tick * 0.012 + 60.0, 3.0), vec2(256.0)) * tiledNoise(vec2(fan * 6.1 - tick * 0.017 + 60.0, 9.0), vec2(256.0));
    return smoothstep(0.16, 0.75, light) * smoothstep(-0.62, 0.55, p.y);
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 place = eye + ray * depth;
    vec3 heart = swimmer(tick);
    vec2 lit_from = tick < ORBIT_TICK ? SPAWN.xz : mix(SPAWN.xz, swimmer(IMPLODE_TICK).xz, 0.75);
    float shown = smoothstep(BEATS[0].x, BEATS[3].x, tick);
    float near = clamp((heart.y - SPAWN.y - 6.0) / 18.0, 0.0, 1.0);

    // The water eats the red first, and the light of the surface with the distance. Nothing in it is ever quite black
    color = max(color * vec3(0.80, 1.12, 1.06), vec3(0.010, 0.022, 0.085) * shown);
    float away = depth * length(ray);
    float lit = shown * exp(-away * 0.035) * smoothstep(1.0, 12.0, away);
    if (away < 70.0) color += SUN * (color + 0.05) * (1.6 + 1.6 * near) * caustic(place.xz * 0.55, tick) * lit;
    color += SUN * shafts(p, vec3(lit_from.x, SURFACE + 14.0, lit_from.y), tick) * (0.10 + 0.24 * near) * shown;

    // The surface from below, a round window of light that breaks up in the waves
    float up = (SURFACE - eye.y) / max(ray.y, 1.0e-4);
    if (ray.y > 0.0 && up < depth) {
        vec2 window = eye.xz + ray.xz * up;
        vec2 off = window - lit_from;
        float open = exp(-dot(off, off) / 26.0);
        color = mix(color, SUN * (0.25 + 0.9 * open + 1.1 * caustic(window * 0.8, tick)),
            smoothstep(9.6, 5.0, length(window - SPAWN.xz)) * (0.3 + 0.7 * near) * shown);
    }

    // The sphere of a heartbeat shines on its edge, where the ray goes through the most of it
    if (tick < ORBIT_TICK) {
        for (int i = 0; i < BEATS.length(); i++) {
            vec2 edge = call(i, normalize(ray), tick);
            color += SUN * edge.y * (0.55 * crest(edge.x, 0.05) + 0.16 * exp(min(edge.x, 0.0) * 2.2) * smoothstep(0.06, -0.06, edge.x));
        }
    }

    vec2 gap = p - seen_at(heart).xy;
    return color + SUN * (0.0018 + 0.006 * near) / (dot(gap, gap) + 0.09) * shown;
}
"""

SPLASH_AFTER: str = """
// The crown of water that the impact throws up around the heroes, a ring that the ray of the pixel goes through twice, the far side first.
vec3 crown(vec3 color, vec3 ray, float depth, float top, float since) {
    float tall = 8.0 * smoothstep(-2.0, 9.0, since) * smoothstep(34.0, 12.0, since);
    vec2 from = eye.xz - SPAWN.xz;
    float reach = 1.6 + 0.5 * (Heroes - 1.0) * HERO_GAP + 0.40 * since;
    float a = dot(ray.xz, ray.xz);
    float b = dot(from, ray.xz);
    float inside = b * b - a * (dot(from, from) - reach * reach);
    if (inside < 0.0 || tall < 0.1) return color;

    for (float side = 1.0; side > -2.0; side -= 2.0) {
        float along = (side * sqrt(inside) - b) / a;
        if (along < 0.0 || along > depth) continue;
        vec3 spot = eye + ray * along - vec3(SPAWN.x, top - 1.5 - 0.006 * since * since, SPAWN.z);
        float around = (atan(spot.z, spot.x) / 6.2831853 + 0.5) * 40.0;
        float tongues = tiledNoise(vec2(around, 7.0 + 0.02 * since), vec2(40.0, 256.0));
        float under = tall * (0.38 + 0.55 * tongues + 0.12 * tiledNoise(vec2(around * 3.0, 3.0 + 0.12 * since), vec2(120.0, 256.0))) - spot.y;
        if (under < 0.0) continue;

        // A sheet thin enough to be seen through, white where it breaks up
        float streak = tiledNoise(vec2(around * 5.0, 0.7 * spot.y - 0.34 * since), vec2(200.0, 256.0));
        float foam = min(1.0, 0.95 * exp(-under * 5.0) + 0.75 * smoothstep(0.62, 0.95, streak) * smoothstep(2.6, 0.2, under));
        float shown = mix(0.20, 0.90, foam) * smoothstep(-2.5, 0.5, spot.y) * smoothstep(0.0, 1.5, tall);
        color = mix(color, mix(vec3(0.10, 0.48, 0.85), vec3(0.88, 0.98, 1.0), foam), shown);
    }
    return color;
}

// The water bursts: it stands as a crown, sprays the screen, falls back as drops, and leaves its light dancing on the roofs.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float since = tick - IMPACT_TICK;
    float far = depth * length(ray);
    float top = SPAWN.y + LIFT_HEIGHT;

    float wet = smoothstep(130.0, 70.0, far) * smoothstep(2.0, 14.0, since) * smoothstep(DRY_TICK + 24.0, IMPACT_TICK + 20.0, tick);
    vec3 light = vec3(0.50, 0.80, 1.0) * (0.06 + 0.8 * color.b) * 2.6 * caustic((eye + ray * depth).xz * 0.28, 1.4 * tick);
    color = crown(mix(color, color * vec3(0.78, 0.94, 1.12) + light, wet), ray, depth, top, since);

    vec2 off = p - seen_at(vec3(SPAWN.x, top + 1.2, SPAWN.z)).xy;
    float spoke = tiledNoise(vec2((atan(off.y, off.x) / 6.2831853 + 0.5) * 90.0, 3.0), vec2(90.0, 256.0));
    color += SUN * 1.6 * smoothstep(0.50, 0.95, spoke) * crest(length(off) - 0.075 * since * (0.6 + 0.8 * spoke), 0.05 + 0.006 * since) * exp(-since / 8.0);

    float falling = motes(normalize(ray), far, -0.36 * since - 0.004 * since * since, 0.42, vec2(0.8, 3.0));
    color += SUN * 1.5 * falling * smoothstep(2.0, 10.0, since) * smoothstep(DRY_TICK, IMPACT_TICK + 45.0, tick);
    if (tick < DRY_TICK) color += 0.75 * drops((texCoord - 0.5) * vec2(ScreenSize.x / ScreenSize.y, 1.0), tick).z;
    return color;
}
"""

