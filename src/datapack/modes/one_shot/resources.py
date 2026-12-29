
# Imports
from beet import Advancement
from stewbeet.core import Mem, set_json_encoder

from ...definitions.predicates import entity_properties


def write_resources() -> None:
	""" Datapack resources owned by the one_shot mode. """
	ns: str = Mem.ctx.project_id
	Mem.ctx.data[ns].advancements["one_shot/long_shot"] = set_json_encoder(Advancement({
		"criteria": {"requirement": {
			"trigger": "minecraft:player_killed_entity",
			"conditions": {
				"entity": entity_properties({"entity_type": "minecraft:player", "distance": {"absolute": {"min": 30}}}),
				"killing_blow": {"is_direct": False},
			},
		}},
		"rewards": {"function": f"{ns}:modes/one_shot/long_shot"},
	}))

	# A jump on flat ground falls 1.25 blocks
	Mem.ctx.data[ns].advancements["one_shot/falling_shot"] = set_json_encoder(Advancement({
		"criteria": {"requirement": {
			"trigger": "minecraft:player_killed_entity",
			"conditions": {
				"entity": entity_properties({"entity_type": "minecraft:player", "movement": {"fall_distance": {"min": 2}}}),
				"killing_blow": {"is_direct": False},
			},
		}},
		"rewards": {"function": f"{ns}:modes/one_shot/falling_shot"},
	}))

	Mem.ctx.data[ns].advancements["one_shot/killed_player"] = set_json_encoder(Advancement({
		"criteria": {"requirement": {
			"trigger": "minecraft:player_killed_entity",
			"conditions": {"entity": entity_properties({"entity_type": "minecraft:player"})},
		}},
		"rewards": {"function": f"{ns}:modes/one_shot/killed_player"},
	}))

