""" The per-map functions: main file, teleports, spreadplayers and door scan. """
# Imports
from typing import Any

from stewbeet.core import Mem, write_function

from .coordinates import create_tp_coords_string_from_view, get_middle_from_start_and_end
from .shared_memory import SharedMemory

# Constants
RING_TICKS: int = 3
""" A map is preloaded ring by ring from its center. Forcing a chunk makes the server wait for it, while the two chunks around it
on each side load in the background, so every ring is forced on chunks that the ring before it had this long to load. """

MAX_PRELOAD_RINGS: int = 3
""" As many as the LAUNCH_TICK of the intro card leaves time for, on top of the center: 17 by 17 chunks. """


# Functions
def create_main_file(name: str, tp_coords: str = "", racing_pos: tuple[Any, ...] = ()) -> None:
	""" Creates the "main.mcfunction" file

	Args:
		name (str)	: The name of the map racing_pos	(tuple)	: Start position (tuple), orientation (int), and count (int) for the start line
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/survival/{name}/main"

	# Write the first line
	write_function(path, f'\nsummon marker 0 0 0 {{Tags:["{ns}.selected_map"]}}')

	# If there is no race
	if len(racing_pos) == 0:
		write_function(path, f"execute as @e[type=marker,tag={ns}.selected_map] at @s run function {ns}:maps/survival/{name}/teleport_players")
	else:
		write_function(path, f"execute as @e[type=marker,tag={ns}.selected_map] run data modify entity @s Pos set value {tp_coords}\n")
		write_function(path, f"execute as @e[type=marker,tag={ns}.selected_map] at @s in {ns}:game run tp @s ~ ~ ~")
		write_function(path, f"scoreboard players set #count {ns}.data 0")
		write_function(path, f"execute as @a[tag=!detached,tag=!{ns}.watcher,sort=random] run function {ns}:maps/survival/{name}/teleport_players\n")
		write_function(path, f"execute if score #is_race {ns}.data matches 1 in {ns}:game run function {ns}:maps/survival/{name}/if_race")


def create_teleport_players_file(name: str, view: tuple[float, float, float, float, float], racing_pos: tuple[tuple[float, ...], int, int] | tuple[()] = ()) -> None:
	""" Creates the "teleport_players.mcfunction" file\n
	Args:
		name 		(str)	: The name of the map view		(tuple)	: The view position (x, y, z, yaw, pitch) racing_pos	(tuple)	: Start position (tuple), orientation (int), and count (int) for the start line
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/survival/{name}/teleport_players"

	# If there is no race
	if len(racing_pos) == 0:
		write_function(path, f'data modify entity @s Pos set value {create_tp_coords_string_from_view(view)}')
		write_function(path, f'execute at @s in {ns}:game run tp @s ~ ~ ~')
		write_function(path, 'execute at @s run tp @a[tag=!detached] ~ ~ ~')
		write_function(path, f'execute if score #do_spreadplayers {ns}.data matches 1 run function {ns}:maps/survival/{name}/spread_players')
		write_function(path, f'scoreboard players reset #do_spreadplayers {ns}.data')
	else:
		# Get variables
		x, y, z = racing_pos[0]
		orientation = (360 + racing_pos[1]) % 360   # negative to positive, ex: -90 -> 270
		count = racing_pos[2]

		# Write the lines
		for i in range(count):

			# Calculate the coordinates
			j = i % 4
			k = i // 4
			coords = ""
			if orientation == 0:
				coords = f"~{j*2} ~ ~-{k*2}"
			elif orientation == 90:
				coords = f"~{k*2} ~ ~-{j*2}"
			elif orientation == 180:
				coords = f"~{j*2} ~ ~{k*2}"
			elif orientation == 270:
				coords = f"~-{k*2} ~ ~{j*2}"

			# Write the line
			write_function(path, f"execute if score #count {ns}.data matches {i} in {ns}:game positioned {x} {y} {z} run tp @s {coords} {orientation} 0")

		# Write the last lines
		write_function(path, f'\nscoreboard players add #count {ns}.data 1')
		write_function(path, f"scoreboard players operation #count {ns}.data %= #{count} {ns}.data")

	# Add a file to teleport @s to the coordinates
	path: str = f"{ns}:maps/survival/{name}/tp_to_coords"
	x, y, z, yaw, pitch = view
	write_function(path, f"execute in minecraft:overworld run tp @s {x} {y} {z} {yaw} {pitch}")


def create_preload_file(name: str, x: int, z: int, max_range: int, camera: str) -> None:
	""" Creates the "preload.mcfunction" file, which loads the column of the `camera` that opens the intro
	and the area the players are spread on while the intro card opens. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:maps/survival/{name}/preload"

	# In chunks: the area reaches at most this far from the chunk of its center, and each ring brings two more
	reach: int = (max_range + 15) // 16
	last_ring: int = min(MAX_PRELOAD_RINGS, max(0, (reach - 1) // 2))
	side: int = last_ring * 32

	write_function(path, f"""
data modify storage {ns}:main preloaded set value {{map:"{name}",area:"{x - side} {z - side} {x + side} {z + side}",camera:"{camera}"}}

execute if score #preload {ns}.data matches 0 in {ns}:game run forceload add {camera}
""")
	for ring in range(last_ring + 1):
		offsets: range = range(-ring * 32, ring * 32 + 1, 64)
		for dx, dz in ((dx, dz) for dx in offsets for dz in offsets if max(abs(dx), abs(dz)) == ring * 32):
			write_function(path, f"execute if score #preload {ns}.data matches {ring} in {ns}:game run forceload add {x + dx} {z + dz}")
	write_function(path, f"""
scoreboard players add #preload {ns}.data 1
execute if score #preload {ns}.data matches ..{last_ring} run schedule function {path} {RING_TICKS}t
""")


def create_spread_players_file(name: str, start_pos: tuple[int, ...], end_pos: tuple[int, ...], paste_start_height: int, camera: str) -> None:
	""" Creates the "spread_players.mcfunction" and "spread_one_player.mcfunction" files, and "preload.mcfunction"\n
	Args:
		name (str)					: The name of the map start_pos (tuple)			: The start position of the regeneration area end_pos (tuple)				: The end position of the regeneration area paste_start_height (int)	: The height where the map is pasted
	"""
	ns: str = Mem.ctx.project_id
	# Get variables
	x, _, z = get_middle_from_start_and_end(start_pos, end_pos, paste_start_height)
	dx: int = end_pos[0] - x
	dz: int = end_pos[2] - z
	maxRange: int = min(dx, dz)
	if maxRange < 10:
		maxRange = 10
	max_height: int = (end_pos[1] - start_pos[1]) + paste_start_height - 10
	y: int = start_pos[1]
	dy: int = paste_start_height - 1 - y
	create_preload_file(name, x, z, maxRange, camera)

	## Spread players file
	# Create the file
	path: str = f"{ns}:maps/survival/{name}/spread_players"

	# Write the spreadplayers command and the assurance commands
	write_function(path, f"""
execute store success score #spread_found {ns}.data in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @a[tag=!detached]

# A search that finds nothing takes a long time, and the next ones would find nothing either
execute if score #spread_found {ns}.data matches 0 run return fail

## Assurance commands
""")
	for _ in range(SharedMemory.NB_SPREAD_PLAYERS):
		write_function(path, f"""
execute as @a[tag=!detached] at @s if entity @s[y={y},dy={dy}] in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #{ns}:not_spreadplayers in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @s
""")

	## Spread one player file
	path: str = f"{ns}:maps/survival/{name}/spread_one_player"
	write_function(path, f"""
execute store success score #spread_found {ns}.data in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @s
execute if score #spread_found {ns}.data matches 0 run return fail

## Assurance commands
""")
	for _ in range(SharedMemory.NB_SPREAD_PLAYERS):
		write_function(path, f"""
execute at @s if entity @s[y={y},dy={dy}] in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @s
execute at @s if block ~ ~-2 ~ barrier in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @s
execute at @s if block ~ ~-1 ~ #{ns}:not_spreadplayers in {ns}:game run spreadplayers {x} {z} 0 {maxRange} under {max_height} false @s
""")

