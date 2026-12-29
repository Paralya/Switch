
# List of the maps that have been generated
generated_maps: list[str] = []
survival_maps: list[str] = []

map_areas: dict[str, tuple[tuple[int, int, int], tuple[int, int, int]]] = {}
""" First and last corner of each map in the dimension of the games. """

# Constants
class SharedMemory:
	PRINT_PROGRESS: bool = False        # If True, details about the files generation will be printed
	NB_SPREAD_PLAYERS: int = 24         # Number of times to try to spread the players
	BLOCKS_PER_DIVISION: int = 1600     # Most blocks a /clone copies in a tick, but for the rounding (see calculate_divider())

