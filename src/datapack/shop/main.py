
# Imports
from ..sounds.shop import write_shop_sounds
from .shared_memory import ordered_shops
from .utils import (
	general_translations,
	generate_shop,
	generate_trigger,
	write_raw_functions,
)


# Main function
def main() -> None:
	write_shop_sounds()

	# Write the hand-authored shop functions first (global / description / pitchout): pitchout's tutorial body shares
	# the switch:shop/pitchout path with the generated upgrade logic, and write_function appends, so it must come before generate_shop()
	write_raw_functions()

	# Generate all the shops
	for i, (shop_name, shop_dict) in enumerate(ordered_shops().items()):
		generate_shop(i, shop_name, shop_dict)

	# Write the trigger function
	generate_trigger()

	# Write the general translations
	general_translations()

