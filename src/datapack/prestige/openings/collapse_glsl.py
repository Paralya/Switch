""" GLSL of the collapse: rings of light around the lobby, then the black hole the heroes turn into. `PACES` comes from `collapse.py`. """
# Constants
TORN_LIGHT: str = """
const vec3 GLOW = vec3(0.16, 0.95, 0.56);

// The lobby comes out of the dark as far as the wave of each heartbeat has gone, and what is behind it comes up on the last one.
vec2 lobby_light(vec3 place, float tick) {
    float spread = length(place.xz - SPAWN.xz);
    float lit = (1.0 - smoothstep(160.0, 320.0, spread)) * (1.0 - exp(-max(tick - BEATS[3].x, 0.0) / 9.0));
    float ring = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        vec2 gone = wave_of(i, PACES[i], tick);
        lit = max(lit, 1.0 - smoothstep(0.7 * gone.x, gone.x + 0.01, spread));
        ring += gone.y * crest(spread - gone.x, 0.4 + 1.3 * PACES[i]);
    }
    return vec2(lit, tick < ORBIT_TICK ? 0.6 * ring : 0.0);
}
"""

BENT_LENS: str = """
// The point of the screen before space is bent, and how far what it shows is.
vec2 whole;
float beyond;

// How wide the shadow around the heroes is, in blocks.
float horizon(float tick) {
    return (1.10 + 0.31 * (Heroes - 1.0) * HERO_GAP) * smoothstep(ORBIT_TICK - 8.0, CONVERGE_TICK + 6.0, tick);
}

// Until the cut, each wave bends what it passes over. Then the light that comes from behind the heroes goes around them.
vec2 lens(vec2 p, float tick) {
    vec2 aspect = vec2(ScreenSize.x / ScreenSize.y, 1.0);
    whole = p;
    beyond = min(0.05 / max(texture(DepthSampler, p / aspect + 0.5).r, 1.0e-6), 1500.0);
    if (tick >= IMPACT_TICK) return p;

    if (tick < ORBIT_TICK) {
        vec3 place = eye + beyond * (ahead + 2.0 * HALF_VIEW * (right * p.x + above * p.y));
        vec2 out_from = p - seen_at(SPAWN + vec3(0.0, 2.0, 0.0)).xy;
        float bent = 0.0;
        for (int i = 0; i < BEATS.length(); i++) {
            vec2 gone = wave_of(i, PACES[i], tick);
            float off = (length(place.xz - SPAWN.xz) - gone.x) / (0.8 + 2.2 * PACES[i]);
            bent += gone.y * off * exp(-off * off);
        }
        return p - out_from / max(length(out_from), 0.05) * 0.050 * bent;
    }

    float edge = horizon(tick);
    vec3 seen = seen_at(hero_at(0.0, tick));
    if (edge < 0.02 || beyond < seen.z + 0.7) return p;
    vec2 off = p - seen.xy;
    float away = length(off) * 2.0 * HALF_VIEW * seen.z;

    // Never the heroes themselves, who would show again around the shadow
    float body = 1.35 + 0.5 * (Heroes - 1.0) * HERO_GAP;
    return away < body ? p : seen.xy + off * max(away - 1.7 * edge * edge / away, body) / away;
}
"""

DISC_PAINT: str = """
const vec3 TILT = vec3(0.2873, 0.9578, 0.0);
const vec3 LEAN = vec3(0.1690, 0.9387, -0.3004);

// From the colour of the light up to white, by how hot it is.
vec3 glowing(float heat) {
    return GLOW * heat + vec3(0.80, 0.95, 0.85) * heat * heat * heat * 0.22;
}

// Where a ray goes through the plane of a disc, from the middle of the disc, then how far along the ray, under 0 behind the camera.
vec4 crossing(vec3 ray, vec3 heart, vec3 axis) {
    float slope = dot(ray, axis);
    float along = dot(heart - eye, axis) / (abs(slope) < 1.0e-4 ? 1.0e-4 : slope);
    return vec4(eye + ray * along - heart, along);
}

// Threads of light along the turn of a disc, `turned` being how many turns they have made where the point is.
float threads(vec3 off, float turned, float across) {
    float turn = atan(off.z, off.x) / 6.2831853 + 0.5 - turned;
    return tiledNoise(vec2(turn * 14.0, across), vec2(14.0, 256.0)) * 0.65 + tiledNoise(vec2(turn * 30.0, 2.1 * across), vec2(30.0, 256.0)) * 0.55;
}

// Until the cut: a ring of light around the whole lobby for each heartbeat, lit by its wave. The inner ones turn faster, as in any disc.
float rings(vec3 ray, float depth, float tick) {
    const float RADII[] = float[](7.0, 13.5, 22.0, 34.0);
    vec4 at = crossing(ray, SPAWN + vec3(0.0, 6.0, 0.0), LEAN);
    float away = length(at.xyz);
    if (at.w < 0.0 || at.w > depth || away > 44.0 || away < 3.0) return 0.0;

    float heat = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        float since = tick - BEATS[i].x - 4.0;
        float grown = smoothstep(0.0, 15.0, since);
        heat += grown * (0.85 + 1.6 * hit(since, 20.0)) * crest(away - RADII[i] * (0.75 + 0.25 * grown), 0.11 * RADII[i] + 0.5);
    }
    float streaks = threads(at.xyz, 0.045 * tick / pow(away, 0.8), 0.9 * away);
    return heat * (0.10 + 1.7 * streaks * streaks);
}

// From the cut on: the disc around the heroes, 0 beside it and behind the scene.
float disc(vec3 ray, float depth, vec3 heart, float edge, float tick) {
    vec4 at = crossing(ray, heart, TILT);
    float away = length(at.xyz) / edge;
    if (at.w < 0.0 || at.w > depth || away < 1.3 || away > 5.5) return 0.0;

    // Hottest near the shadow, and on the side that comes toward the camera
    float streaks = threads(at.xyz, (tick - ORBIT_TICK) * 0.052 / pow(away, 1.5), 7.0 * away);
    float toward = dot(normalize(cross(TILT, at.xyz)), normalize(ray));
    return pow(1.5 / away, 1.6) * smoothstep(1.3, 1.6, away) * smoothstep(5.5, 3.0, away) * (0.25 + 1.9 * streaks * streaks) * (1.0 - 0.55 * toward);
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 straight = ahead + 2.0 * HALF_VIEW * (right * whole.x + above * whole.y);
    if (tick < ORBIT_TICK) return color + glowing(rings(straight, beyond, tick));
    float edge = horizon(tick);
    if (edge < 0.02) return color;
    vec3 heart = hero_at(0.0, tick);
    vec3 seen = seen_at(heart);
    vec2 off = (whole - seen.xy) * 2.0 * HALF_VIEW * seen.z / edge;
    float away = length(off);
    float force = smoothstep(ORBIT_TICK - 6.0, CONVERGE_TICK + 6.0, tick);

    // Behind the heroes: the shadow, the thread of light around it, and the far side of the disc, which shows over and under it
    if (beyond > seen.z + 0.7) {
        float turn = atan(off.y, off.x) / 6.2831853 + 0.5;
        float streaks = tiledNoise(vec2(turn * 16.0 + tick * 0.10, away * 5.0), vec2(16.0, 256.0));
        color *= smoothstep(0.97, 1.03, away);
        color += glowing(1.5 * smoothstep(0.98, 1.10, away) * exp(-3.4 * (away - 1.0)) * (0.35 + 1.1 * streaks) * force);
        color += vec3(0.85, 1.0, 0.92) * 1.5 * crest(away - 1.06, 0.040) * force;
    }
    return color + glowing(1.35 * force * disc(straight, beyond, heart, edge, tick));
}
"""

JETS_AFTER: str = """
// The disc flies apart, and what fell in comes back out as two jets along its axis.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float since = tick - IMPACT_TICK;
    if (since > 60.0) return color;
    vec3 heart = SPAWN + vec3(0.0, LIFT_HEIGHT + 1.0, 0.0);
    vec4 at = crossing(ray, heart, TILT);
    if (at.w > 0.0 && at.w < depth) {
        float turn = atan(at.z, at.x) / 6.2831853 + 0.5;
        float streaks = tiledNoise(vec2(turn * 40.0, 3.0 + 0.02 * since), vec2(40.0, 256.0));
        float front = 1.5 + 0.95 * since;
        float gap = length(at.xyz) - front * (0.88 + 0.24 * streaks);
        float left = 1.0 - since / 60.0;
        color += glowing(1.5 * left * left * (crest(gap, 0.5 + 0.02 * front) + 0.35 * exp(min(gap, 0.0) * 0.30) * step(gap, 0.0) * streaks));
    }

    // Where the ray of the pixel passes closest to the axis of the jets
    vec3 way = normalize(ray);
    vec3 beside = cross(way, TILT);
    float apart = abs(dot(heart - eye, beside)) / max(length(beside), 1.0e-4);
    float slant = dot(way, TILT);
    float reached = (dot(heart - eye, way) - slant * dot(heart - eye, TILT)) / max(1.0 - slant * slant, 1.0e-4);
    float climbed = abs(dot(eye + way * reached - heart, TILT));
    if (reached > 0.0 && reached < depth * length(ray)) {
        float wide = 0.10 + 0.030 * climbed;
        float knots = 0.6 + 0.7 * tiledNoise(vec2(climbed * 0.55 - since * 1.1 + 200.0, 5.0), vec2(256.0));
        float shown = smoothstep(7.0 * since + 2.0, 6.0 * since - 6.0, climbed) * exp(-climbed / 40.0) * exp(-since / 15.0);
        color += (vec3(0.85, 1.0, 0.92) * crest(apart, wide) * 1.8 + GLOW * crest(apart, 4.5 * wide) * 0.6) * knots * shown;
    }
    return color;
}
"""

