
# Imports
from typing import Any

from beet.contrib.worldgen import Dimension, DimensionType, WorldgenBiome
from beet.library.data_pack import Timeline, WorldClock
from stewbeet.core import Mem, set_json_encoder

from ...resource_pack.sky import NIGHT, sky_color, sky_tracks


def void_generator(dimension_type: str, biome: str = "minecraft:the_void") -> dict[str, Any]:
	""" A fresh flat-void dimension of the given type (shared shape by the game, void, build_battle and competitive dimensions). """
	return {
		"type": dimension_type,
		"generator": {
			"type": "minecraft:flat",
			"settings": {
				"biome": biome,
				"lakes": False,
				"features": False,
				"layers": [],
				"structure_overrides": [],
			},
		},
	}


def keyframes(*frames: tuple[int, Any]) -> list[dict[str, Any]]:
	return [{"ticks": ticks, "value": value} for ticks, value in frames]


SKY_ANGLE_EASE: dict[str, list[float]] = {"cubic_bezier": [0.362, 0.241, 0.638, 0.759]}

DAY_TRACKS: dict[str, dict[str, Any]] = {
	"minecraft:audio/firefly_bush_sounds": {"keyframes": keyframes((12600, True), (23401, False)), "modifier": "or"},
	"minecraft:gameplay/bees_stay_in_hive": {"keyframes": keyframes((12542, True), (23460, False)), "modifier": "or"},
	"minecraft:gameplay/cat_waking_up_gift_chance": {"ease": "constant", "keyframes": keyframes((362, 0.0), (23667, 0.7)), "modifier": "maximum"},
	"minecraft:gameplay/creaking_active": {"keyframes": keyframes((12600, True), (23401, False)), "modifier": "or"},
	"minecraft:gameplay/eyeblossom_open": {"keyframes": keyframes((12600, True), (23401, False))},
	"minecraft:gameplay/monsters_burn": {"keyframes": keyframes((12542, False), (23460, True)), "modifier": "or"},
	"minecraft:gameplay/sky_light_level": {"keyframes": keyframes((133, 1.0), (11867, 1.0), (13670, 0.26666668), (22330, 0.26666668)), "modifier": "multiply"},
	"minecraft:gameplay/turtle_egg_hatch_chance": {"ease": "constant", "keyframes": keyframes((21062, 1.0), (21905, 0.002)), "modifier": "maximum"},
	"minecraft:visual/moon_angle": {"ease": SKY_ANGLE_EASE, "keyframes": keyframes((6000, 540.0), (6000, 180.0))},
	"minecraft:visual/sky_light_color": {"keyframes": keyframes((730, "#ffffff"), (11270, "#ffffff"), (13140, "#7a7aff"), (22860, "#7a7aff")), "modifier": "multiply"},
	"minecraft:visual/sky_light_factor": {"keyframes": keyframes((730, 1.0), (11270, 1.0), (13140, 0.24), (22860, 0.24)), "modifier": "multiply"},
	"minecraft:visual/star_angle": {"ease": SKY_ANGLE_EASE, "keyframes": keyframes((6000, 360.0), (6000, 0.0))},
	"minecraft:visual/star_brightness": {"keyframes": keyframes(
		(92, 0.037), (627, 0.0), (11373, 0.0), (11732, 0.016), (11959, 0.044), (12399, 0.143),
		(12729, 0.258), (13228, 0.5), (22772, 0.5), (23032, 0.364), (23356, 0.225), (23758, 0.101),
	), "modifier": "maximum"},
	"minecraft:visual/sun_angle": {"ease": SKY_ANGLE_EASE, "keyframes": keyframes((6000, 360.0), (6000, 0.0))},
}
""" The tracks of vanilla `minecraft:day` (26.3 server data) that the procedural sky leaves alone, so a game night plays like a vanilla one.
	The sunrise and sunset fan is left out: `core/sky` draws its own halo there. """


def write_dimensions() -> None:
	""" Build the shared dimensions explicitly under the switch namespace.
		(Dimension and DimensionType are registered as custom types in load_datapack_json beforehand.)

		Games run on the clock `switch:game`, so `time of switch:game set` leaves the lobby's `minecraft:overworld` clock alone.
		Their type is vanilla `minecraft:overworld` with that clock and a `switch:day` timeline driven by it.
		A server restart is needed to load a changed type, clock or timeline: /reload ignores them.
	"""
	ns: str = Mem.ctx.project_id
	switch = Mem.ctx.data[ns]
	switch.world_clocks["game"] = set_json_encoder(WorldClock({}))
	switch.timelines["day"] = set_json_encoder(Timeline({"clock": f"{ns}:game", "period_ticks": 24000, "tracks": DAY_TRACKS | sky_tracks()}))
	switch[DimensionType]["game"] = set_json_encoder(DimensionType({
		"ambient_light": 0.0,
		"attributes": {
			"minecraft:audio/ambient_sounds": {"mood": {"block_search_extent": 8, "offset": 2.0, "sound": "minecraft:ambient.cave", "tick_delay": 6000}},
			"minecraft:audio/background_music": {
				"creative": {"max_delay": 24000, "min_delay": 12000, "sound": "minecraft:music.creative"},
				"default": {"max_delay": 24000, "min_delay": 12000, "sound": "minecraft:music.game"},
			},
			"minecraft:gameplay/bed_rule": {"can_set_spawn": "always", "can_sleep": "when_dark", "error_message": {"translate": "block.minecraft.bed.no_sleep"}},
			"minecraft:gameplay/nether_portal_spawns_piglin": True,
			"minecraft:gameplay/respawn_anchor_works": False,
			"minecraft:gameplay/straw_bed_rule": {
				"can_set_spawn": "never", "can_sleep": "when_dark", "destroy_on_leave": True, "error_message": {"translate": "block.minecraft.bed.no_sleep"},
			},
			"minecraft:visual/ambient_light_color": "#0a0a0a",
			"minecraft:visual/cloud_color": "#ccffffff",
			"minecraft:visual/cloud_height": 192.33,
			"minecraft:visual/fog_color": "#c0d8ff",
			"minecraft:visual/sky_color": "#78a7ff",
		},
		"coordinate_scale": 1.0,
		"default_clock": f"{ns}:game",
		"has_ceiling": False,
		"has_ender_dragon_fight": False,
		"has_skylight": True,
		"height": 384,
		"infiniburn": "#minecraft:infiniburn_overworld",
		"logical_height": 384,
		"min_y": -64,
		"monster_spawn_block_light_limit": 0,
		"monster_spawn_light_level": {"type": "minecraft:uniform", "max_inclusive": 7, "min_inclusive": 0},
		"timelines": ["minecraft:villager_schedule", f"{ns}:day", "minecraft:moon", "minecraft:early_game"],
	}))
	switch[Dimension]["game"] = set_json_encoder(Dimension(void_generator(f"{ns}:game")))
	switch[Dimension]["void"] = set_json_encoder(Dimension(void_generator("minecraft:overworld")))
	write_competitive_dimension()


def write_competitive_dimension() -> None:
	""" The map of the competitive session, in an endless night with the aurora of `core/sky` and a light snowfall.
		Its biome is its own because `minecraft:the_void` sets a sky color, which wins over the one of the dimension type.
	"""
	ns: str = Mem.ctx.project_id
	switch = Mem.ctx.data[ns]
	switch[WorldgenBiome]["competitive"] = set_json_encoder(WorldgenBiome({
		"attributes": {
			"minecraft:visual/ambient_particles": [
				{"particle": {"type": "minecraft:snowflake"}, "probability": 0.0015},
				{"particle": {"type": "minecraft:white_ash"}, "probability": 0.004},
			],
		},
		"carvers": [],
		"downfall": 0.5,
		"effects": {"water_color": "#3f76e4", "grass_color": "#8fa8a0", "foliage_color": "#8fa8a0"},
		"features": [],
		"has_precipitation": False,
		"temperature": 0.0,
	}))
	switch[DimensionType]["competitive"] = set_json_encoder(DimensionType({
		"ambient_light": 0.0,
		"attributes": {
			"minecraft:gameplay/eyeblossom_open": True,
			"minecraft:gameplay/sky_light_level": 0.26666668,
			"minecraft:visual/ambient_light_color": "#0f1018",
			"minecraft:visual/cloud_color": "#00ffffff",
			"minecraft:visual/fog_color": "#0c0f16",
			"minecraft:visual/fog_start_distance": 60.0,
			"minecraft:visual/fog_end_distance": 700.0,
			"minecraft:visual/moon_angle": 40.0,
			"minecraft:visual/sky_color": sky_color(NIGHT),
			"minecraft:visual/sky_light_color": "#8a9cff",
			"minecraft:visual/sky_light_factor": 0.34,
			"minecraft:visual/star_brightness": 0.5,
			"minecraft:visual/sun_angle": 180.0,
		},
		"coordinate_scale": 1.0,
		"has_ceiling": False,
		"has_ender_dragon_fight": False,
		"has_skylight": True,
		"height": 384,
		"infiniburn": "#minecraft:infiniburn_overworld",
		"logical_height": 384,
		"min_y": -64,
		"monster_spawn_block_light_limit": 0,
		"monster_spawn_light_level": 0,
	}))
	switch[Dimension]["competitive"] = set_json_encoder(Dimension(void_generator(f"{ns}:competitive", f"{ns}:competitive")))

