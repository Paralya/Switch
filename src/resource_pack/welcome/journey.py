""" The screen effect of the journey, from the click on a language to the lobby. """
# Imports
from math import cos, hypot, radians, sin

from beet import FragmentShader, Texture
from PIL import Image
from stewbeet import POST_SHADER_HEADER, Mem, timed_post_effect
from stouputils.typing import JsonDict

from ...datapack.welcome import definitions
from ...datapack.welcome.definitions import CUBE_AHEAD, CUBE_PITCH, CUBE_SIDE, CUT_TICKS, LETTER_TICKS
from ..intro.text import Glyph
from ..prestige.effects import glsl_vec3
from .captions import BAND_HEIGHT
from .cube import (
	BORDER,
	CORNER,
	CREAM,
	EDGE,
	INK,
	LANGUAGES,
	NIGHT,
	SHINES,
	WALL_SHADES,
	Color,
	Place,
	cube_pictures,
	letter_places,
	window,
)
from .journey_shaders import JOURNEY_FSH, KEEP_FSH, MEMORY_GLSL, REMEMBER_FSH
from .logo import FACE_SIDE

# Constants
JOURNEY_EFFECT: str = "welcome/journey"
FACES: tuple[str, ...] = ("side", "top", "fr_lit", "en_lit")
""" Pictures of the cube in its texture, from left to right. """
WORD: str = "SWITCH"
WORD_HEIGHT: int = 7
LETTER_GLOW: Color = (70, 58, 92)
LETTER_LINE: float = 0.0032
""" Darkest colour inside its letters, close to the sky of the lobby, and thickness of the line around them, as a share of the screen. """

FOCAL: float = 0.714
""" Distance from the eye to a screen 1 high, for the default field of view of the game. """
REST: float = 27
""" Distance from the eye to the face of the cube before it opens, in pixels of the cube. """
ROOM_LIGHT: float = 0.5
""" Light left in the lobby around it. """
LIGHTS: tuple[tuple[float, float, float], tuple[float, float, float]] = ((0.2, 1, -0.7), (-0.2, 1, 0.7))
""" Where the two lights of the game come from. """


# Functions
def write_journey_effect(glyphs: dict[str, Glyph]) -> None:
	""" Register the effect, which keeps its own time from its first frame on, and follows the camera. """
	ns: str = Mem.ctx.project_id
	assets = Mem.ctx.assets[ns]
	word, stem = drawn_word(glyphs)
	sheet: Image.Image = Image.new("RGBA", (FACE_SIDE * len(FACES), FACE_SIDE + WORD_HEIGHT))
	sheet.paste(drawn_faces(), (0, 0))
	sheet.paste(word, (0, FACE_SIDE))
	assets.textures[f"effect/{JOURNEY_EFFECT}"] = Texture(sheet)

	header: str = shared_numbers(word.width, stem)
	for name, source in (("remember", REMEMBER_FSH), ("keep", KEEP_FSH), ("travel", JOURNEY_FSH)):
		assets.fragment_shaders[f"post/welcome_{name}"] = FragmentShader(f"""{POST_SHADER_HEADER}
#include <minecraft:globals.glsl>
#include <{ns}:clock.glsl>
{header}{MEMORY_GLSL}{source}""")

	screen: JsonDict = {"sampler_name": "In", "target": "minecraft:main"}
	depth: JsonDict = {"sampler_name": "Depth", "target": "minecraft:main", "use_depth_buffer": True}
	memory: JsonDict = {"sampler_name": "Memory", "target": "memory_next"}
	cube: JsonDict = {"sampler_name": "Cube", "location": f"{ns}:{JOURNEY_EFFECT}", "width": sheet.width, "height": sheet.height}
	timed_post_effect(
		JOURNEY_EFFECT, f"{ns}:post/welcome_travel", {},
		inputs=[memory, {"sampler_name": "Lobby", "target": "lobby"}, cube],
		pre_passes=[
			prepare("welcome_remember", "memory_next", [{**memory, "target": "memory"}, screen, depth]),
			prepare("copy", "memory", [{**memory, "sampler_name": "In"}]),
			prepare("welcome_keep", "lobby", [memory, screen]),
		],
		targets={
			"memory": {"width": 3, "height": 1, "persistent": True, "clear_color": 0},
			"memory_next": {"width": 3, "height": 1},
			"lobby": {"persistent": True, "clear_color": 0},
		},
	)


def prepare(shader: str, target: str, inputs: list[JsonDict]) -> JsonDict:
	""" A pass that runs before the one that draws the screen. """
	return {
		"vertex_shader": "minecraft:core/screentriangle", "fragment_shader": f"{Mem.ctx.project_id}:post/{shader}",
		"inputs": inputs, "output": target,
	}


def drawn_faces() -> Image.Image:
	""" The FACES side by side. The alpha of a pixel is its height: 1 under the face, 128 on it, 255 above. """
	pictures: dict[str, Image.Image] = cube_pictures()
	sheet: Image.Image = Image.new("RGBA", (FACE_SIDE * len(FACES), FACE_SIDE))
	for rank, name in enumerate(FACES):
		heights: Image.Image = Image.new("L", (FACE_SIDE, FACE_SIDE), 128)
		if name.endswith("_lit"):
			letters: set[Place] = letter_places(name.removesuffix("_lit"))
			for place in window():
				heights.putpixel(place, 255 if place in letters else 1)
		face: Image.Image = pictures[name].convert("RGBA")
		face.putalpha(heights)
		sheet.paste(face, (FACE_SIDE * rank, 0))
	return sheet


def drawn_word(glyphs: dict[str, Glyph]) -> tuple[Image.Image, float]:
	""" The name of the server in the bold letters of the game, and where the middle of the stem of its T is.

	The red of a pixel is the rank of its letter, from 1.
	"""
	letters: list[Image.Image] = [glyphs[letter].image.convert("L").point(lambda value: 255 if value else 0) for letter in WORD]
	letters = [letter.crop(letter.getbbox()) for letter in letters]
	word: Image.Image = Image.new("RGBA", (sum(letter.width + 2 for letter in letters) - 1, WORD_HEIGHT))
	left: int = 0
	stem: float = 0
	for rank, letter in enumerate(letters):
		# The game draws a bold letter twice, one pixel apart
		for column in (left, left + 1):
			word.paste((rank + 1, 0, 0, 255), (column, 0), letter)
		if WORD[rank] == "T":
			stem = left + (letter.width + 1) / 2
		left += letter.width + 2
	return word, stem


def shared_numbers(word_width: int, stem: float) -> str:
	""" What the shaders share with the functions, which includes every number of `definitions.py`. """
	pitch: float = radians(CUBE_PITCH)
	front: float = CUBE_AHEAD / cos(pitch) / CUBE_SIDE * FACE_SIDE - FACE_SIDE / 2
	numbers: dict[str, float] = {name: value for name, value in vars(definitions).items() if isinstance(value, int | float)}
	numbers |= {
		"BORDER": BORDER, "EDGE": EDGE, "CORNER": CORNER, "WOOD_SHINE": SHINES[0], "BAND_HEIGHT": BAND_HEIGHT,
		"FRONT": front, "REST": REST, "FOCAL": FOCAL, "ROOM_LIGHT": ROOM_LIGHT, "LAST_CUT": CUT_TICKS[-1], "LETTER_LINE": LETTER_LINE,
	}
	return f"""
{"\n".join(f"#define {name} {float(value)}" for name, value in numbers.items())}
#define SIDE {FACES.index("side")}
#define TOP {FACES.index("top")}
#define FRENCH {FACES.index("fr_lit")}
#define INK {glsl_vec3(shares(INK))}
#define NIGHT {glsl_vec3(shares(NIGHT))}
#define CREAM {glsl_vec3(shares(CREAM))}
#define LETTER_GLOW {glsl_vec3(shares(LETTER_GLOW))}
#define WALL_SHADES vec2{WALL_SHADES}
#define LIGHT_A {glsl_vec3(seen_from(pitch, LIGHTS[0]))}
#define LIGHT_B {glsl_vec3(seen_from(pitch, LIGHTS[1]))}
#define WORD vec2({word_width}.0, {WORD_HEIGHT}.0)
#define STEM vec2({float(stem)}, 4.0)
const float LETTERS[{len(WORD)}] = float[{len(WORD)}]({", ".join(f"{tick}.0" for tick in LETTER_TICKS)});
const vec3 GLOWS[2] = vec3[2]({", ".join(glsl_vec3(shares(language.glow)) for language in LANGUAGES)});

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;
"""


def seen_from(pitch: float, light: tuple[float, float, float]) -> tuple[float, float, float]:
	""" Direction of a light for somebody who looks to the south, `pitch` radians down: to their right, above them, then toward them.

	>>> seen_from(0, (0, 0, -2))
	(0.0, 0.0, 1.0)
	"""
	x, y, z = (axis / hypot(*light) for axis in light)
	return -x + 0.0, y * cos(pitch) + z * sin(pitch) + 0.0, y * sin(pitch) - z * cos(pitch)


def shares(color: Color) -> tuple[float, float, float]:
	red, green, blue = (channel / 255 for channel in color)
	return red, green, blue

