
# Imports
import importlib
from pathlib import Path

from stouputils.typing import JsonDict

from .definitions import write_modes_load_file

# Constants
MODE_SHOPS: dict[str, dict[str, JsonDict]] = {}
""" Shop of every mode declaring one, keyed by mode id and filled by generate_all_modes(). """

NOT_GENERATED_MODES: frozenset[str] = frozenset({"pvpswap"})
""" Disabled mode folders whose sources write no file. """


# Main function
def generate_all_modes():
	write_modes_load_file()

	# Dynamically import and run "write_mode" for every submodule package in this directory
	# (does not depend on MODES: a mode generates even if commented out in the minigames list)
	package_dir: Path = Path(__file__).parent
	for entry in sorted(package_dir.iterdir()):
		if not entry.is_dir() or entry.name == "__pycache__" or entry.name in NOT_GENERATED_MODES:
			continue
		if not (entry / "main.py").is_file():
			continue

		module = importlib.import_module(f".{entry.name}.main", package=__package__)
		if hasattr(module, "write_mode"):
			module.write_mode()

		# A mode may own datapack resources (advancements, predicates, loot tables, tags, ...) declared in a sibling resources.py exposing write_resources().
		if (entry / "resources.py").is_file():
			resources = importlib.import_module(f".{entry.name}.resources", package=__package__)
			if hasattr(resources, "write_resources"):
				resources.write_resources()

		# A mode may sell upgrades, declared as SHOP in a sibling shop.py
		if (entry / "shop.py").is_file():
			shop = importlib.import_module(f".{entry.name}.shop", package=__package__)
			MODE_SHOPS[entry.name] = shop.SHOP

