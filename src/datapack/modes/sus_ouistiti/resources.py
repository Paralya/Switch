
# Imports
from beet import Advancement
from stewbeet.core import Mem, set_json_encoder

from ...definitions.predicates import entity_properties


def write_resources() -> None:
	""" Datapack resources owned by the sus_ouistiti mode. """
	ns: str = Mem.ctx.project_id

	# A knockback into the lava also counts as a kill, but its damage is no player attack
	Mem.ctx.data[ns].advancements["sus_ouistiti/sword_kill"] = set_json_encoder(Advancement({
		"criteria": {"requirement": {
			"trigger": "minecraft:player_killed_entity",
			"conditions": {
				"player": entity_properties({"equipment": {"mainhand": {"items": ["minecraft:diamond_sword"]}}}),
				"entity": entity_properties({"entity_type": "minecraft:player"}),
				"killing_blow": {"tags": [{"id": "#minecraft:is_player_attack", "expected": True}]},
			},
		}},
		"rewards": {"function": f"{ns}:modes/sus_ouistiti/sword_kill"},
	}))

