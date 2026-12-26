""" Sounds of the clock: the last ten seconds of a game, then the bell that ends it. """
# Imports
from stewbeet import Mem, write_function

from ..utils.score import Cue, note_pitch, play, write_cues

# Constants
LAST_SECONDS: dict[int, str] = {5: "E4", 4: "F4", 3: "G4", 2: "A4", 1: "B4"}
""" Note of each of the last five seconds, over the ticking. """


# Functions
def write_time_up_sounds() -> None:
	""" Write `sounds/time_up/second`, run on each of the last ten seconds, and `sounds/time_up/bell`. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:sounds/time_up"
	players: str = "@a[tag=!detached]"

	write_function(f"{path}/second", "\n".join([
		*(
			f"execute if score #remaining_time {ns}.data matches {second} run {play(players, 'block.note_block.hat', 1, 0.8 if second % 2 else 1.1)}"
			for second in range(10, 0, -1)
		),
		*(
			f"execute if score #remaining_time {ns}.data matches {second} run {play(players, 'block.note_block.iron_xylophone', 0.9, note_pitch('iron_xylophone', note))}"
			for second, note in LAST_SECONDS.items()
		),
	]))
	write_cues(f"{path}/bell", players, [Cue(tick, "block.bell.use", 1, 1.3) for tick in (0, 5, 10)])

