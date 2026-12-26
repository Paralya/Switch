""" Sounds of the floor of Block Party: its fall, then a chime for the players still up. """
# Imports
from stewbeet import Mem

from ..utils.score import Cue, Part, write_cues


# Functions
def write_floor_sounds() -> None:
	path: str = f"{Mem.ctx.project_id}:sounds/floor/fall"
	write_cues(path, "@a[tag=!detached]", [
		Cue(0, "entity.breeze.wind_burst", 1, 0.7),
		Cue(0, "block.note_block.basedrum", 1, 0.5),
	])
	write_cues(path, "@a[tag=!detached,gamemode=adventure]", Part("chime", 0.7, 30, 2, "C6 E6 G6").cues())

