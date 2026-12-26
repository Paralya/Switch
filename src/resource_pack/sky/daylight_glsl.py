""" Dawn, noon and dusk of `core/sky`. """
# Constants
DAYLIGHT_GLSL: str = """// 0 opposite the sun, 1 under it, from the horizontal directions only.
float sunSide(vec3 direction, vec3 sun) {
    return dot(normalize(direction.xz + vec2(1e-4)), normalize(sun.xz)) * 0.5 + 0.5;
}

// Dawn: pastel sky, crepuscular rays fanning from the sun to the antisolar point, Earth's shadow and Belt of Venus opposite, lit cirrus.
vec3 dawnSky(vec3 direction, int variant, float wraps) {
    vec3 horizonSun = pick(variant, vec3(1.00, 0.70, 0.52), vec3(1.00, 0.80, 0.45), vec3(0.78, 0.95, 0.85));
    vec3 horizonAnti = pick(variant, vec3(0.52, 0.50, 0.72), vec3(0.66, 0.60, 0.58), vec3(0.50, 0.56, 0.78));
    vec3 middle = pick(variant, vec3(0.86, 0.66, 0.80), vec3(0.95, 0.80, 0.60), vec3(0.66, 0.78, 0.92));
    vec3 zenith = pick(variant, vec3(0.30, 0.42, 0.78), vec3(0.32, 0.56, 0.74), vec3(0.28, 0.40, 0.80));
    vec3 belt = pick(variant, vec3(0.98, 0.66, 0.78), vec3(1.00, 0.76, 0.62), vec3(0.85, 0.68, 0.95));
    vec3 shadow = pick(variant, vec3(0.42, 0.46, 0.66), vec3(0.55, 0.55, 0.62), vec3(0.40, 0.48, 0.70));
    vec3 glow = pick(variant, vec3(1.00, 0.86, 0.62), vec3(1.00, 0.90, 0.55), vec3(0.85, 1.00, 0.88));

    float elevation = max(direction.y, 0.0);
    float side = sunSide(direction, DAWN_SUN);
    float sunDot = dot(direction, DAWN_SUN);

    vec3 color = mix(mix(horizonAnti, horizonSun, side * side), middle, smoothstep(0.0, 0.14, elevation));
    color = mix(color, zenith, smoothstep(0.1, 0.75, elevation));
    float anti = (1.0 - side) * (1.0 - side);
    color = mix(color, shadow, anti * (1.0 - smoothstep(0.015, 0.09, elevation)) * 0.75);
    color = mix(color, belt, anti * exp(-pow((elevation - 0.16) / 0.07, 2.0)) * 0.75);

    vec3 u = normalize(cross(DAWN_SUN, vec3(0.0, 0.0, 1.0)));
    float angle = atan(dot(direction, cross(DAWN_SUN, u)), dot(direction, u)) / TAU + 0.5;
    float beams = tiledNoise(vec2(angle * 40.0 + wraps * 40.0, 0.5), vec2(40.0)) * 0.65 + tiledNoise(vec2(angle * 97.0 - wraps * 97.0, 3.5), vec2(97.0)) * 0.35;
    float beamMask = (pow(max(sunDot, 0.0), 5.0) + pow(max(-sunDot, 0.0), 6.0) * 0.6) * smoothstep(0.0, 0.1, elevation) * (1.0 - smoothstep(0.99, 1.0, sunDot));
    color *= 1.0 + (smoothstep(0.3, 0.75, beams) - 0.45) * beamMask * 0.2;

    vec2 plane = direction.xz / (elevation + 0.08);
    vec2 wind = vec2(dot(plane, DAWN_WIND), dot(plane, vec2(-DAWN_WIND.y, DAWN_WIND.x)));
    // Coverage barely changes along the wind: its edges then run beside the fibres instead of cutting them all on one line.
    float coverage = tiledNoise(wind * vec2(0.08, 0.55) + vec2(wraps * 3.0, 0.0), vec2(3.0, 64.0));
    // The bend changes by less than one unit per unit across (0.9 x 0.55 x 1.5 for the steepest noise slope), so the fibres never fold into loops.
    float across = wind.y + coverage * 0.9;
    float fine = tiledNoise(vec2(wind.x * 0.9 + wraps * 32.0, across * 31.0 + 5.0), vec2(16.0, 4096.0));
    float coarse = tiledNoise(vec2(wind.x * 0.4 + wraps * 8.0, across * 9.0), vec2(8.0, 1024.0));
    // Near the horizon and the wind's vanishing point a fine fibre gets thinner than a pixel and breaks into dashes, so the coarse ones carry on alone.
    float fibres = mix(coarse * 0.55 + fine * 0.45, coarse, smoothstep(0.3, 0.6, fwidth(across) * 31.0));
    float filament = fwidth(fibres);
    float cirrus = smoothstep(0.28, 0.58, coverage) * smoothstep(0.52 - filament, 0.78 + filament, fibres) * smoothstep(0.03, 0.2, elevation) * (1.0 - smoothstep(0.45, 0.8, elevation));
    vec3 cirrusColor = mix(belt, glow, side) * (1.1 + 0.3 * pow(max(sunDot, 0.0), 4.0));
    color = mix(color, cirrusColor, cirrus * 0.85);

    if (elevation < 0.07) {
        float azimuth = atan(direction.z, direction.x) / TAU + 0.5;
        float mist = tiledFbm(vec2(azimuth * 32.0, elevation * 140.0), vec2(32.0, 512.0), wraps, 3);
        mist = smoothstep(0.5, 0.7, mist) * (1.0 - smoothstep(0.01, 0.07, elevation));
        color = mix(color, mix(horizonAnti * 1.25, glow, pow(side, 3.0)), mist * 0.6);
    }

    color += glow * (pow(max(sunDot, 0.0), 12.0) * 0.18 + pow(max(sunDot, 0.0), 200.0) * 0.6);
    return color;
}

// Noon: a ring of cel-shaded cumulus towers on the horizon, a paler ring behind it, fair-weather puffs overhead and a 22 degree halo.
vec3 noonSky(vec3 direction, int variant, float wraps) {
    vec3 horizon = pick(variant, vec3(0.72, 0.86, 0.98), vec3(0.70, 0.95, 0.92), vec3(0.98, 0.84, 0.92));
    vec3 zenith = pick(variant, vec3(0.12, 0.38, 0.86), vec3(0.05, 0.58, 0.72), vec3(0.62, 0.55, 0.92));
    vec3 lit = pick(variant, vec3(1.00, 1.00, 1.00), vec3(1.00, 0.97, 0.88), vec3(1.00, 0.97, 0.98));
    vec3 shade = pick(variant, vec3(0.62, 0.70, 0.86), vec3(0.92, 0.72, 0.62), vec3(0.62, 0.84, 0.82));

    float elevation = max(direction.y, 0.0);
    vec3 color = mix(horizon, zenith, pow(smoothstep(0.0, 1.0, elevation), 0.55));

    float azimuth = atan(direction.z, direction.x) / TAU + 0.5;
    for (int ring = 0; ring < 2; ring++) {
        float far = float(1 - ring);
        float towers = tiledFbm(vec2(azimuth * 9.0 + far * 4.0, far * 11.0), vec2(9.0, 64.0), -wraps, 3);
        float top = (0.015 + 0.3 * pow(smoothstep(0.3, 0.72, towers), 1.4)) * (1.0 - far * 0.4);
        float puff = tiledFbm(vec2(azimuth * 72.0, elevation * 30.0 + far * 13.0), vec2(72.0, 512.0), -wraps, 3);
        float inside = top + (puff - 0.5) * 0.07 - elevation;
        float cloud = smoothstep(0.0, 0.006, inside);
        float height = clamp(elevation / max(top, 0.02), 0.0, 1.0);
        float terminator = smoothstep(0.42, 0.5, height + (puff - 0.5) * 0.7);
        vec3 body = mix(shade, lit, terminator);
        body = mix(body, horizon, far * 0.55 + (1.0 - height) * 0.25);
        color = mix(color, body, cloud);
    }

    // Below 15 degrees the puffs sit behind the tower ring, so their two fbm are skipped there.
    if (elevation > NOON_PUFFS_MIN_ELEVATION) {
        vec2 plane = direction.xz / (elevation + 0.12);
        float field = tiledFbm(plane * 2.4, vec2(32.0), wraps, 4);
        float fieldNear = tiledFbm(plane * 2.4 - normalize(plane + vec2(1e-4)) * 0.35, vec2(32.0), wraps, 4);
        float edge = fwidth(field);
        float threshold = 0.63 + 0.2 * (1.0 - smoothstep(0.15, 0.45, elevation));
        // The fade hides the band where the derivative straddles the branch.
        float puffs = smoothstep(threshold - edge, threshold + edge, field) * smoothstep(NOON_PUFFS_MIN_ELEVATION, NOON_PUFFS_MIN_ELEVATION + 0.05, elevation);
        float belly = 1.0 - smoothstep(threshold - 0.03, threshold + 0.01, fieldNear);
        color = mix(color, mix(lit, shade, belly * 0.85), puffs);
    }

    float sunAngle = acos(clamp(dot(direction, NOON_SUN), -1.0, 1.0));
    color += vec3(0.30, 0.22, 0.18) * exp(-pow((sunAngle - 0.375) / 0.010, 2.0)) * 0.6 + vec3(0.18, 0.24, 0.32) * exp(-pow((sunAngle - 0.395) / 0.016, 2.0)) * 0.5;
    color += vec3(1.0, 0.98, 0.9) * pow(max(direction.y, 0.0), 40.0) * 0.4;
    return color;
}

// Dusk: saturated bands, stratus streaks silhouetted with sunlit undersides, a lit mackerel layer and the first stars on the dark side.
vec3 duskSky(vec3 direction, int variant, float wraps, float seconds) {
    vec3 horizonSun = pick(variant, vec3(1.00, 0.45, 0.16), vec3(1.00, 0.42, 0.45), vec3(1.00, 0.68, 0.30));
    vec3 horizonAnti = pick(variant, vec3(0.80, 0.48, 0.58), vec3(0.72, 0.48, 0.80), vec3(0.52, 0.72, 0.80));
    vec3 middle = pick(variant, vec3(0.72, 0.22, 0.38), vec3(0.62, 0.20, 0.62), vec3(0.45, 0.62, 0.66));
    vec3 zenith = pick(variant, vec3(0.10, 0.08, 0.26), vec3(0.06, 0.18, 0.32), vec3(0.06, 0.20, 0.34));
    vec3 ember = pick(variant, vec3(1.00, 0.62, 0.22), vec3(1.00, 0.55, 0.72), vec3(1.00, 0.82, 0.45));
    vec3 silhouette = pick(variant, vec3(0.20, 0.08, 0.16), vec3(0.20, 0.08, 0.26), vec3(0.10, 0.16, 0.22));

    float elevation = max(direction.y, 0.0);
    float side = sunSide(direction, DUSK_SUN);
    float sunDot = dot(direction, DUSK_SUN);

    vec3 horizon = mix(horizonAnti, horizonSun, pow(side, 2.5));
    vec3 color = mix(horizon, middle, smoothstep(0.0, 0.3 + 0.1 * side, elevation));
    color = mix(color, zenith, smoothstep(0.15, 0.85, elevation));
    color += ember * (pow(max(sunDot, 0.0), 6.0) * 0.35 + pow(max(sunDot, 0.0), 90.0) * 0.6);

    float azimuth = atan(direction.z, direction.x) / TAU + 0.5;
    vec2 bandUv = vec2(azimuth * 24.0, elevation * 55.0);
    float band = tiledFbm(bandUv, vec2(24.0, 512.0), wraps * 2.0, 4);
    float bandBelow = tiledFbm(bandUv - vec2(0.0, 0.9), vec2(24.0, 512.0), wraps * 2.0, 4);
    float strata = smoothstep(0.55, 0.62, band) * smoothstep(0.012, 0.04, elevation) * (1.0 - smoothstep(0.16, 0.3, elevation));
    float underside = clamp((band - bandBelow) * 5.0, 0.0, 1.0);
    vec3 streak = mix(silhouette, ember * 1.1, underside * (0.25 + 0.75 * pow(side, 1.5)));
    color = mix(color, streak, strata * 0.9);

    vec2 plane = direction.xz / (elevation + 0.1);
    float coverage = tiledFbm(vec2(plane.x * 1.5, plane.y * 0.8), vec2(32.0), wraps, 3);
    float ripples = coverage * (0.62 + 0.38 * sin(plane.x * 22.0 + plane.y * 4.0 + coverage * 9.0));
    float mackerel = smoothstep(0.5 - fwidth(ripples), 0.52 + fwidth(ripples), ripples) * smoothstep(0.25, 0.45, elevation) * (1.0 - smoothstep(0.85, 1.0, elevation));
    vec3 mackerelColor = mix(silhouette * 1.6, ember, pow(side, 3.0) * 0.8 + 0.1);
    color = mix(color, mackerelColor, mackerel * 0.5);

    float darkSide = smoothstep(0.25, 0.8, elevation) * (1.0 - side) * (1.0 - mackerel);
    color += vec3(stars(direction, seconds)) * darkSide * 0.8;
    return color;
}
"""

