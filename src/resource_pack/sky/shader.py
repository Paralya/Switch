""" Procedural skies of `switch:game`: `core/sky` draws the moment it reads in `sky_color`. """
# Imports
from beet import FragmentShader, VertexShader
from stewbeet.core import Mem

from .daylight_glsl import DAYLIGHT_GLSL
from .moments import DAWN, DUSK, NIGHT, NOON, SKY_SIGNATURE_RG
from .night_glsl import NIGHT_GLSL
from .noise_glsl import NOISE_GLSL

# Constants
SKY_VSH: str = """#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
layout(location = 2) out vec3 skyPosition;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    skyPosition = Position;
}
"""

HEADER_GLSL: str = """#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:globals.glsl>

layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
layout(location = 2) in vec3 skyPosition;

layout(location = 0) out vec4 fragColor;
"""

CODES_GLSL: str = f"""// The switch:day timeline writes the moment into sky_color: blue holds the code, red and green follow it in the ratio of SKY_SIGNATURE_RG.
const vec2 SKY_SIGNATURE_RG = vec2({SKY_SIGNATURE_RG[0]}.0, {SKY_SIGNATURE_RG[1]}.0) / 255.0;
const int NOON_CODE = {NOON.code};
const int DAWN_CODE = {DAWN.code};
const int DUSK_CODE = {DUSK.code};
const int NIGHT_CODE = {NIGHT.code};
"""

CONSTANTS_GLSL: str = """// Sun of the vanilla day timeline at ticks 0 and 12000: 12.4 degrees above the east and west horizons.
const vec3 DAWN_SUN = vec3(0.9768, 0.2142, 0.0);
const vec3 DUSK_SUN = vec3(-0.9768, 0.2142, 0.0);
const vec3 NOON_SUN = vec3(0.0, 1.0, 0.0);

// Direction the dawn cirrus are stretched along, 65 degrees from the sun's azimuth so their vanishing point stays out of the rays.
const vec2 DAWN_WIND = vec2(0.4226, 0.9063);

// sin(15 degrees)
const float NOON_PUFFS_MIN_ELEVATION = 0.2588;

// SkyRenderer draws the sky on a disc 16 blocks up with a radius of 512, so its rim sits 1.79 degrees above the horizon.
// Under the rim the screen keeps the fog colour, so the sky must have faded fully into it there or a hard line shows.
const float SKY_DISC_EDGE = 0.0312;

// GameTime wraps every 1200 s: every drift below moves a whole noise period per wrap, so the wrap is seamless.
const float WRAP_SECONDS = 1200.0;
const float TAU = 6.2831853;
"""

MAIN_GLSL: str = """void main() {
    int code = int(ColorModulator.b * 255.0 + 0.5);
    bool marked = all(lessThan(abs(ColorModulator.rg * 255.0 - SKY_SIGNATURE_RG * float(code)), vec2(0.51)));
    int noon = NOON_CODE - code;
    int dawn = DAWN_CODE - code;
    int dusk = DUSK_CODE - code;
    int night = NIGHT_CODE - code;
    bool known = noon >= 0 && noon < 3 || dawn >= 0 && dawn < 3 || dusk >= 0 && dusk < 3 || night >= 0 && night < 3;
    if (!marked || !known) {
        fragColor = apply_fog(ColorModulator, sphericalVertexDistance, cylindricalVertexDistance, 0.0, FogSkyEnd, FogSkyEnd, FogSkyEnd, FogColor);
        return;
    }

    vec3 direction = normalize(skyPosition);
    float seconds = GameTime * WRAP_SECONDS;
    float wraps = GameTime;
    vec3 color = noon >= 0 && noon < 3 ? noonSky(direction, noon, wraps)
        : dawn >= 0 && dawn < 3 ? dawnSky(direction, dawn, wraps)
        : dusk >= 0 && dusk < 3 ? duskSky(direction, dusk, wraps, seconds)
        : nightSky(direction, night, seconds);
    color = mix(color, FogColor.rgb, 1.0 - smoothstep(SKY_DISC_EDGE, 0.13, direction.y));
    fragColor = vec4(color, 1.0);
}
"""

SKY_FSH: str = "\n".join((HEADER_GLSL, CODES_GLSL, CONSTANTS_GLSL, NOISE_GLSL, DAYLIGHT_GLSL, NIGHT_GLSL, MAIN_GLSL))


# Functions
def write_sky_shader() -> None:
	""" Register the `core/sky` override under minecraft. """
	minecraft = Mem.ctx.assets["minecraft"]
	minecraft.fragment_shaders["core/sky"] = FragmentShader(SKY_FSH)
	minecraft.vertex_shaders["core/sky"] = VertexShader(SKY_VSH)

