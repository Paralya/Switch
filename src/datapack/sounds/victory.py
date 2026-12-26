""" Sounds of the end of a game: a fanfare for the winners, a soft close for the others. """
# Imports
from stewbeet import Mem, write_function

from ..utils.score import Cue, Part, write_cues

# Constants
FANFARE: list[Cue] = [
	*Part("trumpet", 0.7, 0, 2, "G4 G4 G4 E4+C5 . . E4+G4+E5").cues(),
	*Part("bass", 1, 6, 6, "C2 C2+G2").cues(),
	*Part("bell", 0.5, 12, 2, "C6 E6 G6 C7").cues(),
	Cue(18, "entity.firework_rocket.twinkle", 0.6),
]

CLOSE: list[Cue] = [
	*Part("harp", 0.8, 0, 4, "E4+G4 D4+F4 C4+E4").cues(),
	*Part("bass", 0.7, 8, 1, "C2").cues(),
	*Part("chime", 0.3, 12, 1, "G5").cues(),
]


# Functions
def write_victory_sounds() -> None:
	""" Write `sounds/victory/main`, run once the winners are tagged. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:sounds/victory"
	write_cues(f"{path}/winners", f"@a[tag=!detached,tag={ns}.end_winner]", FANFARE)
	write_cues(f"{path}/others", f"@a[tag=!detached,tag=!{ns}.end_winner]", CLOSE)
	write_function(f"{path}/play", f"""
function {path}/winners
function {path}/others
""")

	# A game that ends on its clock first rings: #end_at is 100 when a last survivor ended it
	write_function(f"{path}/main", f"""
execute unless score #end_at {ns}.data matches 100 run return run schedule function {path}/play 16t
function {path}/play
""")

