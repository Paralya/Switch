
# Imports
from beet import Advancement
from stewbeet.core import Mem, set_json_encoder

from ...definitions.predicates import entity_properties


def write_resources() -> None:
	""" Datapack resources owned by the thunder_spear mode. """
	ns: str = Mem.ctx.project_id

	# The explosion of an arrow is dealt by a tnt, which is no projectile
	Mem.ctx.data[ns].advancements["thunder_spear/arrow_kill"] = set_json_encoder(Advancement({
		"criteria": {"requirement": {
			"trigger": "minecraft:player_killed_entity",
			"conditions": {
				"entity": entity_properties({"entity_type": "minecraft:player"}),
				"killing_blow": {"tags": [{"id": "#minecraft:is_projectile", "expected": True}]},
			},
		}},
		"rewards": {"function": f"{ns}:modes/thunder_spear/arrow_kill"},
	}))

