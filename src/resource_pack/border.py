""" The closing border: a square of four walls, one block wide until its display scales it, whose picture the shader of the items draws.

The stripes come from the place of each pixel in the world, so they keep their size whatever the scale.
"""
# Imports
import stouputils as stp
from beet import ItemModel, Model, Texture
from PIL import Image
from stewbeet.core import Mem

from ..recolor import PALETTE

# Constants
FADE_TICKS: int = 40
""" Time the walls take to appear, from the game time their tint holds, modulo 24000. """

SHOWN: int = 0xFFFFFF
""" Tint of the walls once they have appeared: GameTime starts again every 24000 ticks, and the fade would with it. """

BORDER_GLSL: str = f"""
const vec3  BORDER_COLOR = vec3{tuple(bytes.fromhex(PALETTE["blue"][1:]))} / 255.;
const float BORDER_FADE  = {FADE_TICKS}.;

// Blocks from the viewer up to which the walls are full, then out of sight
const float BORDER_NEAR  = 4.;
const float BORDER_FAR   = 16.;
""" + """
// Opacity across a stripe and the gap that follows it, two pixels each
const float BORDER_STRIPE[8] = float[](.94, .88, .73, .35, 0., 0., 0., 0.);

float borderStripe(float pixel) {
    return BORDER_STRIPE[int(mod(pixel, 16.)) / 2];
}

// Stripes that slide along the walls, under a wave of light that climbs them
vec4 computeBorder() {
    float near = 1. - smoothstep(BORDER_NEAR, BORDER_FAR, length(vPos));
    if (near == 0.) discard;

    float ticks = GameTime * 24000.;
    vec3 world  = vPos + mod(vec3(CameraBlockPos), 16.) - CameraOffset;

    // x + z runs along the four walls without a break at the corners
    vec2 pixel    = floor(vec2(world.x + world.z, world.y) * 8.);
    float slide   = pixel.x - pixel.y + floor(ticks / 2.);
    float stripe  = mix(borderStripe(slide), borderStripe(slide + 1.), fract(ticks / 2.));

    float crest   = pow(.5 + .5 * cos(6.2831853 * (pixel.y / 128. - ticks / 64.)), 6.);
    float opacity = max(stripe * (.8 + .25 * crest), .055 + .51 * crest);
    if (opacity < .1) discard;

    vec3 bytes = round(vTint.rgb * 255.);
    float born = dot(bytes, vec3(65536., 256., 1.));
    float age  = mod(ticks - born + 12000., 24000.) - 12000.;
    float fade = born < 24000. ? smoothstep(0., BORDER_FADE, age) : 1.;
    if (fade == 0.) discard;

    return vec4(mix(BORDER_COLOR, vec3(1.), .5 * crest * step(.01, stripe)), min(opacity, 1.) * fade * near);
}
"""


# Functions
def write_border() -> None:
	""" Register the item model `switch:border`, whose first custom color is the tick its walls appear from, or `SHOWN`. """
	ns: str = Mem.ctx.project_id
	assets = Mem.ctx.assets[ns]
	assets.textures["item/border"] = Texture(Image.new("RGBA", (16, 16), (83, 87, 73, 253)))

	walls = (([0, 8, 0], [16, 24, 0]), ([0, 8, 16], [16, 24, 16]), ([0, 8, 0], [0, 24, 16]), ([16, 8, 0], [16, 24, 16]))
	assets.models["item/border"] = Model(stp.json_dump({
		"textures": {"wall": f"{ns}:item/border"},
		"elements": [
			{"from": start, "to": end, "faces": {
				face: {"uv": [0, 0, 16, 16], "texture": "#wall", "tintindex": 0}
				for face in (("west", "east") if start[0] == end[0] else ("north", "south"))
			}}
			for start, end in walls
		],
	}))
	assets.item_models["border"] = ItemModel(stp.json_dump({"model": {
		"type": "minecraft:model", "model": f"{ns}:item/border",
		"tints": [{"type": "minecraft:custom_model_data", "index": 0, "default": SHOWN}],
	}}))

