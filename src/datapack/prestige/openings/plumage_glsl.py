""" GLSL of the plumage of the phoenix: wings and a tail of fire, feather by feather. `EXIT_TICK` comes from `phoenix.py`. """
# Constants
PLUMAGE_GLSL: str = """
// How hot a feather is at a point, 0 beside it. It leaves `root` at an `angle`, `size` blocks long and half as wide as its second number, and `curl` bends it.
float feather(vec2 at, vec2 root, float angle, vec2 size, float curl, float tick, float seed) {
    vec2 way = vec2(cos(angle), sin(angle));
    vec2 off = at - root;
    float along = dot(off, way) / size.x;
    if (along < 0.0 || along > 1.0) return 0.0;

    float side = (way.x * off.y - way.y * off.x) / size.y + curl * along * along;
    if (abs(side) > 1.0) return 0.0;
    float lick = tiledNoise(vec2(along * 5.0 - tick * 0.09 + 7.0 * seed, 1.5 * side + 20.0 + 3.0 * seed), vec2(256.0));
    float vane = smoothstep(0.0, 0.18, along) * sqrt(max(1.0 - pow(max(along - 0.62, 0.0) / 0.38, 2.0), 0.0)) * (1.0 - 0.42 * lick * along);
    float edge = abs(side) / max(vane, 0.001);
    if (edge > 1.0) return 0.0;

    // Its shaft shines, its barbs slant toward the tip, and its rim is dark against the feather under it
    float barbs = 0.92 + 0.08 * sin(along * size.x * 85.0 - 9.0 * abs(side));
    float heat = (1.42 - 0.72 * along) * barbs * (1.0 - 0.70 * smoothstep(0.55, 1.0, edge)) + 0.55 * exp(-110.0 * side * side) * (1.0 - 0.7 * along);
    return max(heat + 0.55 * lick * lick * smoothstep(0.50, 0.95, along), 0.06);
}

// How hot a wing is at a point, in blocks outward from its hinge and up, 0 beside it. Short feathers lie over longer ones, and the inner ones over the outer ones.
float wing(vec2 at, float open, float tick) {
    if (length(at - vec2(1.15, 0.25)) > 3.0) return 0.0;
    vec2 elbow = mix(vec2(0.22, 0.42), vec2(0.50, 0.92), open);
    vec2 wrist = mix(vec2(0.42, 0.30), vec2(1.22, 0.86), open);
    for (float row = 0.0; row < 3.0; row++) {
        float count = 8.0 + 2.5 * row;
        for (float i = 0.0; i < count; i++) {
            float part = (i + 0.5) / count;
            float spread = smoothstep(0.0, 1.0, 1.5 * open - 0.5 * part);
            vec2 root = mix(elbow * part, mix(elbow, wrist, part), part);
            float angle = mix(-1.75 + 0.15 * part, mix(-1.66, 0.98, pow(part, 1.2)), spread) + 0.022 * sin(tick * 0.10 + 5.0 * part + row);
            float longest = mix(0.95, 2.45, smoothstep(0.0, 0.92, part)) * (0.94 + 0.12 * hash12(vec2(i, row))) * mix(0.70, 1.0, spread);
            vec2 size = row < 0.5 ? vec2(0.20 * longest + 0.16, 0.115) : row < 1.5 ? vec2(0.46 * longest, 0.125) : vec2(longest, 0.150);
            float heat = feather(at, root, angle, size, 0.45 * part, tick, i + 20.0 * row);
            if (heat > 0.0) return heat * (1.22 - 0.11 * row);
        }
    }
    return 0.0;
}

// How hot both wings are at a pixel, 0 beside them. Each one is an upright plane on the back of a hero: the first of a group for the west, the last for the east.
float wings(vec3 ray, float depth, vec3 heart, float size, float open, float swept, float tick) {
    float since = max(tick - EXIT_TICK, 0.0);
    float breath = 0.055 * sin(since * 0.14) + 0.16 * exp(-since / 9.0) * cos(since * 0.30);
    for (float side = -1.0; side < 2.0; side += 2.0) {
        vec3 hinge = heart + in_row(side < 0.0 ? 0.0 : Heroes - 1.0) + vec3(0.08 * side, 0.30, 0.24) * size;
        vec2 outward = vec2(side * cos(swept), sin(swept));
        vec2 across = vec2(-outward.y, outward.x);
        float along = dot(hinge.xz - eye.xz, across) / dot(ray.xz, across);
        if (along < 0.0 || along > depth) continue;

        vec3 spot = (eye + ray * along - hinge) / size;
        vec2 at = mat2(cos(breath), -sin(breath), sin(breath), cos(breath)) * vec2(dot(spot.xz, outward), spot.y);
        float heat = wing(at, open, tick);
        if (heat > 0.0) return heat;
    }
    return 0.0;
}

// How hot the tail is at a point, in blocks from the middle of a hero, 0 beside it: five long plumes that wave, each one ending in an eye.
float tail(vec2 at, float open, float tick) {
    if (at.y > 0.0 || at.y < -4.4 || abs(at.x) > 2.0) return 0.0;
    for (float i = 0.0; i < 5.0; i++) {
        float side = ceil(0.5 * i) * (mod(i, 2.0) < 0.5 ? 1.0 : -1.0);
        float down = max(-0.40 - at.y, 0.0);
        vec2 off = vec2(at.x - 0.06 * side + 0.075 * down * sin(1.7 * down - tick * 0.12 + 1.3 * side), at.y + 0.40);
        float angle = -1.5708 + 0.21 * side;
        float longest = (3.5 - 0.42 * abs(side)) * open;

        float ring = length(off - 0.90 * longest * vec2(cos(angle), sin(angle))) / 0.20;
        if (ring < 1.0) return 0.35 + 1.25 * smoothstep(0.42, 0.22, ring) + 0.95 * exp(-60.0 * (ring - 0.74) * (ring - 0.74));
        float heat = feather(off, vec2(0.0), angle, vec2(longest, 0.095), 0.0, tick, 50.0 + i);
        if (heat > 0.0) return heat;
    }
    return 0.0;
}
"""

