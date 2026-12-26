""" Sounds of a start: the same note for every second left, then the one that lets the players go. """
# Imports
from stewbeet import Mem

from ..utils.score import Cue, Part, write_cues


# Functions
def write_countdown_sounds() -> None:
	path: str = f"{Mem.ctx.project_id}:sounds/countdown"
	write_cues(f"{path}/second", "@a[tag=!detached]", Part("pling", 0.8, 0, 1, "C4").cues())
	write_cues(f"{path}/go", "@a[tag=!detached]", [
		*Part("pling", 1, 0, 1, "C5").cues(),
		*Part("bell", 0.6, 0, 1, "C6").cues(),
		Cue(0, "entity.firework_rocket.launch", 0.7),
	])

