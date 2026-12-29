""" Screen effects of the prestige ceremony, `/posteffect` chains one after the other.

`pull` sucks the screen in, `opening` and `stage` show the lobby, and `back` opens on the place the player left.
The clock of `opening` runs late by however long the client takes to load the lobby, so `stage` replaces it while the screen is black.
"""
# Imports
from collections.abc import Iterable, Sequence
from itertools import product

from beet import Font, FragmentShader, Texture
from beet.contrib.vanilla import Vanilla
from stewbeet import POST_SHADER_HEADER, JsonDict, Mem, post_uniform, screen_vertex_shader, timed_post_effect

from ...datapack.prestige import definitions
from ...datapack.prestige.definitions import (
	BEAT_REACHES,
	BEAT_TICKS,
	END_TICK,
	GIFT_HELD,
	GROUPS,
	LEVELS,
	ORBIT_TICK,
	RANKS,
	SEAT_TICK,
	SPAWN,
	SUBTITLE_DROP,
)
from ...datapack.prestige.openings import OPENINGS
from ...datapack.prestige.shots import SETTLE
from ...datapack.utils.camera import WAYPOINT_TICKS, Shot
from ..intro.card import BLUR_TARGETS, blur_passes, hex_floats
from ..intro.text import LINE_HEIGHT, TEXT_GLSL, TEXT_WIDTH, Glyph, text_texture
from ..sky.noise_glsl import NOISE_GLSL
from .effect_glsl import BACK_FSH, ELAPSED_GLSL, LOOK_GLSL, PULL_FSH, STAGE_HEAD, STAGE_MAIN, STEADY_FSH

# Constants
PULL_EFFECT: str = "prestige/pull"
BACK_EFFECT: str = "prestige/back"


# Functions
def write_effects(glyphs: dict[str, Glyph]) -> None:
	""" Register the shaders, and the two chains of each level. A level has its own stage shader, for its cameras, its light, its lens and its paint. """
	ns: str = Mem.ctx.project_id
	numbers: str = "\n".join(f"#define {name} {float(value)}" for name, value in vars(definitions).items() if isinstance(value, int | float))
	accents: str = ", ".join(glsl_vec3(hex_floats(level.accent)) for level in LEVELS)
	header: str = f"""{POST_SHADER_HEADER}
#include <minecraft:globals.glsl>
#include <{ns}:clock.glsl>

{numbers}
const vec3 SPAWN = {glsl_vec3(SPAWN)};
const vec3 GIFT_HELD = {glsl_vec3(GIFT_HELD)};
const vec2 BEATS[] = vec2[]({", ".join(f"vec2({tick}, {reach})" for tick, reach in zip(BEAT_TICKS, BEAT_REACHES, strict=True))});
const vec3 ACCENTS[] = vec3[]({accents});
"""
	stage_head: str = ELAPSED_GLSL + TEXT_GLSL + NOISE_GLSL + STAGE_HEAD
	shaders: dict[str, str] = {
		"steady": STEADY_FSH, "pull": ELAPSED_GLSL + PULL_FSH, "back": ELAPSED_GLSL + BACK_FSH,
		**{
			f"stage_{rank}": "".join((
				f"#define DRAINED {float(opening.drained)}\n", look_glsl((*opening.shots, SETTLE)),
				stage_head, opening.light, opening.lens, opening.paint, opening.after, STAGE_MAIN,
			))
			for rank, opening in OPENINGS.items()
		},
	}
	for name, source in shaders.items():
		Mem.ctx.assets[ns].fragment_shaders[f"post/prestige_{name}"] = FragmentShader(header + source)
	steady_effect(PULL_EFFECT, "pull")
	steady_effect(BACK_EFFECT, "back")

	# Ahead of a lagging server, a client waits for the next effect on the black screen that ends each one
	for rank, level in zip(RANKS, LEVELS, strict=True):
		title: str = f"prestige/title_{rank}"
		Mem.ctx.assets[ns].textures[f"effect/{title}"] = Texture(text_texture((f"PRESTIGE {level.numeral}",), glyphs))
		for heroes, (effect_path, start, end) in product(GROUPS, ((opening_effect_path, SEAT_TICK, ORBIT_TICK), (stage_effect_path, ORBIT_TICK, END_TICK))):
			steady_effect(
				effect_path(rank, heroes), f"stage_{rank}",
				{"StageConfig": [
					post_uniform("Accent", "vec3", hex_floats(level.accent)),
					post_uniform("Start", "float", float(start)),
					post_uniform("End", "float", float(end)),
					post_uniform("Rank", "float", float(rank)),
					post_uniform("Heroes", "float", float(heroes)),
				]},
				[
					{"sampler_name": "Depth", "target": "minecraft:main", "use_depth_buffer": True},
					{"sampler_name": "Bloom", "target": "blur", "bilinear": True},
					{"sampler_name": "Text", "location": f"{ns}:{title}", "width": TEXT_WIDTH, "height": LINE_HEIGHT},
				],
			)


def steady_effect(effect: str, shader: str, uniforms: JsonDict | None = None, inputs: Iterable[JsonDict] = ()) -> None:
	""" Register an effect that never goes back: a lagging server sets the clock of its players back, which would play a moment twice. """
	ns: str = Mem.ctx.project_id
	memory: JsonDict = {"width": 2, "height": 1}
	passes: list[JsonDict] = [
		{"vertex_shader": screen_vertex_shader(), "fragment_shader": f"{ns}:post/{name}", "inputs": [source], "output": output}
		for name, source, output in (
			("prestige_steady", {"sampler_name": "Memory", "target": "memory"}, "memory_next"),
			("copy", {"sampler_name": "In", "target": "memory_next"}, "memory"),
		)
	]
	timed_post_effect(
		effect, f"{ns}:post/prestige_{shader}", uniforms or {},
		inputs=[{"sampler_name": "Memory", "target": "memory_next"}, *inputs],
		pre_passes=[*passes, *(blur_passes(f"{ns}:post/bright") if inputs else [])],
		targets={"memory": {**memory, "persistent": True, "clear_color": 0}, "memory_next": memory, **(BLUR_TARGETS if inputs else {})},
	)


def opening_effect_path(rank: int | str, heroes: int | str) -> str:
	""" Path of the chain a level shows for a number of heroes until the cut of ORBIT_TICK, under the project namespace. """
	return f"prestige/opening_{rank}_{heroes}"


def stage_effect_path(rank: int | str, heroes: int | str) -> str:
	""" Path of the chain a level shows for a number of heroes from the cut of ORBIT_TICK, under the project namespace.

	>>> stage_effect_path(3, 1)
	'prestige/stage_3_1'
	"""
	return f"prestige/stage_{rank}_{heroes}"


def look_glsl(shots: Sequence[Shot]) -> str:
	""" GLSL constants telling what the camera looks at along these shots, every WAYPOINT_TICKS ticks. """
	ticks: range = range(shots[0].launch_tick, shots[-1].end + WAYPOINT_TICKS, WAYPOINT_TICKS)
	looks: str = ", ".join(glsl_vec3(next((shot for shot in reversed(shots) if shot.start <= tick), shots[0]).target(tick)) for tick in ticks)
	return f"""
const float LOOK_START = {float(ticks[0])};
const float LOOK_STEP = {float(WAYPOINT_TICKS)};
const vec3 LOOKS[] = vec3[]({looks});
{LOOK_GLSL}"""


def write_subtitle_font() -> None:
	""" Register the vanilla font SUBTITLE_DROP pixels lower. """
	vanilla: Font = Vanilla(ctx=Mem.ctx).mount("assets/minecraft/font").assets.fonts["minecraft:include/default"]
	Mem.ctx.assets[Mem.ctx.project_id].fonts["subtitle"] = Font({"providers": [
		{"type": "space", "advances": {" ": 4}},
		*({**provider, "ascent": provider["ascent"] - SUBTITLE_DROP} for provider in vanilla.data["providers"] if provider["type"] == "bitmap"),
	]})


def glsl_vec3(values: Iterable[float]) -> str:
	return f"vec3({', '.join(str(float(value)) for value in values)})"

