""" The maps of MC Guns System the mode plays on, in the `mgs:multiplayer` dimension: their data and the camera that shows each of them. """
# Imports
import json

import stouputils as stp
from stewbeet import JsonDict, Mem, write_function

from ...maps.generation.survival import map_flight

# Constants
DIMENSION: str = "mgs:multiplayer"
""" Where MC Guns System plays its matches. """

VIEWS: dict[str, tuple[float, float, float, float, float]] = {
	"hijacked":    (111, 160, 514, -75, 32),
	"highrise":    (160, 166, 2169, -60, 27),
	"raid":        (238, 185, 1179, -53, 20),
	"lockdown":    (147, 110, 3168, -135, 26),
	"city":        (259, 108, 4022, 51, 31),
	"underground": (317, 96, 5073, 56, 28),
	"summit":      (294, 139, 6054, 63, 25),
	"bayview":     (180, 106, 7184, -132, 25),
	"studio":      (250, 114, 8070, -41, 27),
	"takeoff":     (387, 121, 9107, 36, 22),
	"cargo":       (362, 126, 10249, 149, 25),
	"launch":      (379, 130, 11125, 27, 19),
	"village":     (359, 120, 12153, 36, 24),
	"plaza":       (493, 129, 13179, 45, 21),
	"strikezone":  (426, 49, 14327, 132, 20),
}
""" Map id of MC Guns System -> where the players discover it from, (x, y, z, yaw, pitch), inside its boundaries for the chunk to be loaded. """


# Functions
def write_maps() -> None:
	""" Register the maps in MC Guns System, and write the `intro` and `watch` functions of each one. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/call_of_duty/maps"
	maps: dict[str, JsonDict] = stp.json_load(f"{stp.get_root_path(__file__)}/maps.json")

	# /maps/register (over the copy a world already has: the blocks of its maps come with this version of the data)
	write_function(f"{path}/register", "\n".join(
		f'data remove storage mgs:maps multiplayer[{{id:"{name}"}}]\ndata modify storage mgs:maps multiplayer append value {json.dumps(data)}'
		for name, data in maps.items()
	), tags=["mgs:maps/register"])

	for name, view in VIEWS.items():
		x, y, z, yaw, pitch = view

		# /maps/<map>/intro
		write_function(f"{path}/{name}/intro", map_flight(view, maps[name]["name"], maps[name]["description"], DIMENSION))

		# /maps/<map>/watch (as a player with no place in the match)
		write_function(f"{path}/{name}/watch", f"execute in {DIMENSION} run tp @s {x} {y} {z} {yaw} {pitch}")

