""" The functions shared by every survival map. """
# Imports
import json
import re

import stouputils as stp
from beet import Function
from stewbeet.core import Mem, write_function

from ....resource_pack.intro.bars import CLOSE_EFFECT, HOLD_EFFECT, OPEN_EFFECT
from ...modes.catalogue import MODES
from .shared_memory import generated_maps, survival_maps

# Constants
CHOOSE_MAP_CALL: re.Pattern[str] = re.compile(r'maps/choose_map_for \{id:"([a-z0-9_]+)", ?maps:(\[[^\]]*\])')
""" Pool id and maps of a call such as `function switch:maps/choose_map_for {id:"race_kart", maps:["a","b"]}`. """


# Functions
def generate_regenerate_every_maps_files() -> None:
	""" Generate a file that launch the regeneration on every map progressively. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/regenerate_every_maps"
	write_function(path, f"data modify storage {ns}:maps to_regenerate set value {{}}")
	for name in survival_maps:
		write_function(path, f"data modify storage {ns}:maps to_regenerate.{name} set value 1b")
	write_function(path, f"schedule function {ns}:maps/loop_regenerate_every_maps 1t")

	## Generate the loop_regenerate_every_maps file
	path: str = f"{ns}:maps/loop_regenerate_every_maps"
	write_function(path, f"""
execute if data storage {ns}:maps to_regenerate{{{survival_maps[-1]}:1b}} run schedule function {ns}:maps/loop_regenerate_every_maps 1t
execute if data storage {ns}:maps to_regenerate{{{survival_maps[0]}:1b}} run function {ns}:maps/survival/{survival_maps[0]}/regenerate
""")
	for i in range(1, len(survival_maps)):
		previous_map = survival_maps[i - 1]
		current_map = survival_maps[i]
		write_function(path, f"execute unless data storage {ns}:maps to_regenerate.{previous_map} if data storage {ns}:maps to_regenerate{{{current_map}:1b}} run function {ns}:maps/survival/{current_map}/regenerate")


def generate_load_file() -> None:
	""" Generate the load file for the survival maps
	Args:
		config: The configuration of the project
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/load_survival"
	for name in generated_maps:
		write_function(path, f'execute if data storage {ns}:main {{map:"{name}"}} run function {ns}:maps/survival/{name}/main')


def generate_regenerate_map_file() -> None:
	""" Generate the regenerate_map file for the survival maps
	Args:
		config: The configuration of the project
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/regenerate_map"
	write_function(path, "# Regenerate the survival maps")
	for name in generated_maps:
		write_function(path, f'execute if data storage {ns}:main {{map:"{name}"}} run function {ns}:maps/survival/{name}/regenerate')

	# Write the last lines
	write_function(path, f"\n# Remove the map from the storage\ndata remove storage {ns}:main map")
	write_function(path, f"\n# Change score of already regenerated map\nscoreboard players set #already_regenerated {ns}.data 1")


def generate_resume_regeneration_file() -> None:
	""" Generate a resume_regeneration file for the survival maps
	Args:
		config: The configuration of the project
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/resume_regeneration"
	write_function(path, "# Resume the regeneration of the survival maps")
	for name in generated_maps:
		write_function(path, f"execute if score #rg_{name} {ns}.data matches 1.. run function {ns}:maps/survival/{name}/regenerate")


def generate_spread_one_player_file() -> None:
	""" Generate the spread_one_player file for the survival maps
	Args:
		config: The configuration of the project
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/spread_one_player"
	write_function(path, "# Spread one player on the survival maps")
	for name in generated_maps:
		write_function(path, f'execute if data storage {ns}:main {{map:"{name}"}} run function {ns}:maps/survival/{name}/spread_one_player')

def generate_intro_spread_file() -> None:
	""" Generate the intro_spread file for the survival maps
	Args:
		config: The configuration of the project
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/intro_spread"
	write_function(path, f"""
data remove storage {ns}:maps intro_spots
execute as @a[tag=!detached] run function {ns}:maps/intro_spot/remember

# Launch the intro spread for the survival maps
""")
	for name in generated_maps:
		write_function(path, f'execute if data storage {ns}:main {{map:"{name}"}} run function {ns}:maps/survival/{name}/intro_spread')

	# /open_bars (Cinemalya fires it as the player when any flight takes off and lands, the lobby ones included)
	write_function(f"{ns}:maps/open_bars", f"""
execute store success score #had_bars {ns}.data run posteffect remove @s {ns}:{HOLD_EFFECT}
execute if score #had_bars {ns}.data matches 1 run posteffect add @s {ns}:{OPEN_EFFECT}
""", tags=["cinemalya:v1/signals/on_waypoint"])

	# /leave_intro (Cinemalya fires it as the player on the tick their gamemode is restored)
	write_function(f"{ns}:maps/leave_intro", "\n".join((
		*(f"posteffect remove @s {ns}:{effect}" for effect in (CLOSE_EFFECT, HOLD_EFFECT, OPEN_EFFECT)),
		f"tag @s remove {ns}.in_map_intro",
	)), tags=["cinemalya:v1/signals/on_finish"])

	# /check_movement (Cinemalya fires it as each player it sets down, whose body is back on them)
	write_function(f"{ns}:maps/check_movement", "gamerule minecraft:player_movement_check true", tags=["cinemalya:v1/signals/on_finish"])


def generate_intro_spot_files() -> None:
	""" Generate the functions that put a player who left during the map intro back in the game.

	Cinemalya forgets the gamemode and the destination of a player who disconnects, who would come back as a spectator.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/intro_spot"
	spot: str = f"{ns}:temp intro_spot"
	sources: dict[str, str] = {
		"gamemode": "playerGameType", "dimension": "Dimension", "x": "Pos[0]", "y": "Pos[1]", "z": "Pos[2]", "yaw": "Rotation[0]", "pitch": "Rotation[1]",
	}

	# /remember (as a player, before the flight takes them)
	remembered: str = "\n".join(f"data modify storage {spot}.{key} set from entity @s {source}" for key, source in sources.items())
	write_function(f"{path}/remember", f"""
execute store result storage {spot}.id int 1 run scoreboard players get @s {ns}.id
{remembered}
function {path}/keep with storage {spot}
""")
	write_function(f"{path}/keep", f"$data modify storage {ns}:maps intro_spots.i$(id) set from storage {spot}")

	# /rejoin (from the next login of a player who left during the intro of the running game)
	gamemodes: str = "\n".join(
		f"execute if data storage {spot}{{gamemode:{number}}} run gamemode {gamemode} @s"
		for number, gamemode in enumerate(("survival", "creative", "adventure"))
	)
	write_function(f"{path}/rejoin", f"""
data remove storage {spot}
execute store result storage {spot}.id int 1 run scoreboard players get @s {ns}.id
function {path}/take with storage {spot}
function {path}/teleport with storage {spot}
{gamemodes}
""")
	write_function(f"{path}/take", f"$data modify storage {spot} set from storage {ns}:maps intro_spots.i$(id)")
	write_function(f"{path}/teleport", "$execute in $(dimension) run tp @s $(x) $(y) $(z) $(yaw) $(pitch)")


def map_pools() -> dict[str, dict[str, list[str]]]:
	""" Mode id -> pool id -> its maps, read from the calls to maps/choose_map_for of each mode, race having a pool per variant. """
	functions = Mem.ctx.data.functions
	pools: dict[str, dict[str, list[str]]] = {}
	for mode in MODES:
		start_files: tuple[str, ...] = tuple(f"{Mem.ctx.project_id}:modes/{mode.id}/{name}" for name in ("start_common", "choose_map_for", "start"))
		content: str = next(functions[file].text for file in start_files if functions.get(file, Function()).text.strip())
		pools[mode.id] = {pool: json.loads(maps) for pool, maps in CHOOSE_MAP_CALL.findall(content)}
	return pools


def generate_preload_file() -> None:
	""" Generate the preload/main file, which picks the map of the game about to launch and starts loading it.
	A mode with a pool per variant chooses its map at the launch, and so does a competitive session, whose host may have banned some.
	"""
	ns: str = Mem.ctx.project_id
	lists: str = "\n".join(
		f'execute if data storage {ns}:main {{current_game:"{mode_id}"}} run function {ns}:maps/list_maps {{id:"{pool}",maps:{json.dumps(maps)}}}'
		for mode_id, pools in map_pools().items() if len(pools) == 1
		for pool, maps in pools.items()
	)
	write_function(f"{ns}:maps/preload/main", f"""
function {ns}:maps/preload/release
execute if score #state {ns}.competitive matches 2 run return 0

data remove storage {ns}:temp maps_to_choose
{lists}
execute unless data storage {ns}:temp maps_to_choose run return 0
function {ns}:maps/pick

data modify storage {ns}:temp preload set value {{}}
data modify storage {ns}:temp preload.map set from storage {ns}:main next_map
function {ns}:maps/preload/start with storage {ns}:temp preload
""")


def generate_map_usage_file() -> None:
	""" Generate the map_usage file for the survival maps, it shows for each map which modes use it
	Args:
		config: The configuration of the project
	"""
	path: str = f"{Mem.ctx.directory}/map_usage.json"
	modes_usage: dict[str, list[str]] = {mode_id: [name for maps in pools.values() for name in maps] for mode_id, pools in map_pools().items()}

	# Now, generate the maps_usage dictionary
	maps_usage: dict[str, list[str]] = {}
	for map_name in generated_maps:
		maps_usage[map_name] = []
		for mode_id, maps_of_mode in modes_usage.items():
			if map_name in maps_of_mode:
				maps_usage[map_name].append(mode_id)

	# Sort the maps_usage dictionary by the length of the lists
	maps_usage = dict(sorted(maps_usage.items(), key=lambda item: len(item[1])))

	# Write the map_usage.json file
	with stp.super_open(path, "w") as f:
		f.write(stp.json_dump([maps_usage, modes_usage], max_level=2))

