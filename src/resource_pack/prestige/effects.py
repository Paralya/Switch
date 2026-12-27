""" Screen effects of the prestige ceremony, `/posteffect` chains one after the other, and the badges its stage shows.

`pull` sucks the screen in, `opening` and `stage` show the lobby, and `back` opens on the place the player left.
The clock of `opening` runs late by however long the client takes to load the lobby, so `stage` replaces it while the screen is black.
"""
# Imports
from collections.abc import Iterable

import stouputils as stp
from beet import Font, FragmentShader, ItemModel, Model, Texture
from beet.contrib.vanilla import Vanilla
from PIL import Image
from stewbeet import POST_SHADER_HEADER, Mem, post_uniform, timed_post_effect

from ...datapack.prestige import definitions
from ...datapack.prestige.definitions import BEAT_REACHES, BEAT_TICKS, LEVELS, ORBIT_TICK, RANKS, SEAT_TICK, SPAWN, SUBTITLE_DROP
from ..intro.card import BLUR_TARGETS, blur_passes, hex_floats
from ..intro.text import LINE_HEIGHT, TEXT_GLSL, TEXT_WIDTH, Glyph, text_texture
from .effect_glsl import BACK_FSH, PULL_FSH, STAGE_FSH

# Constants
PULL_EFFECT: str = "prestige/pull"
OPENING_EFFECT: str = "prestige/opening"
BACK_EFFECT: str = "prestige/back"

STAGE_EFFECT: str = "prestige/stage_"
MIXED_EFFECT: str = "prestige/mixed_"
""" Followed by a level, the highest one of the ceremony. The second is for heroes of several levels, and its title names none. """

STAGE_EFFECTS: tuple[str, ...] = tuple(f"{effect}{rank}" for effect in (STAGE_EFFECT, MIXED_EFFECT) for rank in RANKS)

BADGE_SIDE: int = 32
""" Pixels of the square each badge is centred in, so that they all share one scale. """


# Functions
def write_effects(glyphs: dict[str, Glyph]) -> None:
	""" Register the three shaders, and the stage chains of each level. """
	ns: str = Mem.ctx.project_id
	numbers: str = "\n".join(f"#define {name} {float(value)}" for name, value in vars(definitions).items() if isinstance(value, int | float))
	accents: str = ", ".join(glsl_vec3(hex_floats(level.accent)) for level in LEVELS)
	header: str = f"""{POST_SHADER_HEADER}
#include <minecraft:globals.glsl>
#include <{ns}:clock.glsl>

{numbers}
const vec3 SPAWN = {glsl_vec3(SPAWN)};
const vec2 BEATS[] = vec2[]({", ".join(f"vec2({tick}, {reach})" for tick, reach in zip(BEAT_TICKS, BEAT_REACHES, strict=True))});
const vec3 ACCENTS[] = vec3[]({accents});
"""
	for name, source in {"pull": PULL_FSH, "stage": TEXT_GLSL + STAGE_FSH, "back": BACK_FSH}.items():
		Mem.ctx.assets[ns].fragment_shaders[f"post/prestige_{name}"] = FragmentShader(header + source)
	timed_post_effect(PULL_EFFECT, f"{ns}:post/prestige_pull", {})
	timed_post_effect(BACK_EFFECT, f"{ns}:post/prestige_back", {})

	mixed_title: str = f"{MIXED_EFFECT}title"
	titles: dict[str, str] = {mixed_title: "PRESTIGE", **{f"{STAGE_EFFECT}{rank}": f"PRESTIGE {LEVELS[rank - 1].numeral}" for rank in RANKS}}
	for name, title in titles.items():
		Mem.ctx.assets[ns].textures[f"effect/{name}"] = Texture(text_texture((title,), glyphs))

	# The title comes long after the opening, which is the same for every level
	chains: list[tuple[str, int, int, str]] = [
		(OPENING_EFFECT, SEAT_TICK, 1, mixed_title),
		*((f"{STAGE_EFFECT}{rank}", ORBIT_TICK, rank, f"{STAGE_EFFECT}{rank}") for rank in RANKS),
		*((f"{MIXED_EFFECT}{rank}", ORBIT_TICK, rank, mixed_title) for rank in RANKS),
	]
	for effect, start, rank, title in chains:
		timed_post_effect(
			effect, f"{ns}:post/prestige_stage",
			{"StageConfig": [
				post_uniform("Accent", "vec3", hex_floats(LEVELS[rank - 1].accent)),
				post_uniform("Start", "float", float(start)),
				post_uniform("Rank", "float", float(rank)),
			]},
			inputs=[
				{"sampler_name": "Depth", "target": "minecraft:main", "use_depth_buffer": True},
				{"sampler_name": "Bloom", "target": "blur", "bilinear": True},
				{"sampler_name": "Text", "location": f"{ns}:{title}", "width": TEXT_WIDTH, "height": LINE_HEIGHT},
			],
			pre_passes=blur_passes(f"{ns}:post/bright"),
			targets=BLUR_TARGETS,
		)


def write_subtitle_font() -> None:
	""" Register the vanilla font SUBTITLE_DROP pixels lower. """
	vanilla: Font = Vanilla(ctx=Mem.ctx).mount("assets/minecraft/font").assets.fonts["minecraft:include/default"]
	Mem.ctx.assets[Mem.ctx.project_id].fonts["subtitle"] = Font({"providers": [
		{"type": "space", "advances": {" ": 4}},
		*({**provider, "ascent": provider["ascent"] - SUBTITLE_DROP} for provider in vanilla.data["providers"] if provider["type"] == "bitmap"),
	]})


def glsl_vec3(values: Iterable[float]) -> str:
	return f"vec3({', '.join(str(float(value)) for value in values)})"


def write_badge_items() -> None:
	""" Register the badge of each level as an item, thick like a sword in the hand. """
	assets = Mem.ctx.assets[Mem.ctx.project_id]
	for rank in RANKS:
		badge: Image.Image = Image.open(f"{stp.get_root_path(__file__, go_up=3)}/assets/textures/switch_badges/prestige_{rank}.png").convert("RGBA")
		square: Image.Image = Image.new("RGBA", (BADGE_SIDE, BADGE_SIDE))
		square.paste(badge, ((BADGE_SIDE - badge.width) // 2, (BADGE_SIDE - badge.height) // 2))
		name: str = f"prestige/badge_{rank}"
		model: str = f"{Mem.ctx.project_id}:item/{name}"
		assets.textures[f"item/{name}"] = Texture(square)
		assets.models[f"item/{name}"] = Model({"parent": "minecraft:item/generated", "textures": {"layer0": model}})
		assets.item_models[name] = ItemModel({"model": {"type": "minecraft:model", "model": model}})

