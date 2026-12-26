""" Sounds of the vote: a round opening, one's own vote, the last five seconds. """
# Imports
from stewbeet import Mem, write_function

from ..utils.score import Part, note_pitch, play, write_cues

# Constants
LAST_SECONDS: dict[int, str] = {98: "E4", 79: "F4", 59: "G4", 39: "A4", 19: "B4"}
""" Note of each of the last five seconds, by the ticks left when the seconds shown change. A vote sped up goes straight to 98. """


# Functions
def write_vote_sounds() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:sounds/vote"
	voters: str = "@a[tag=!detached]"

	write_cues(f"{path}/round_1", voters, Part("chime", 0.8, 0, 3, "G5 C6").cues())
	write_cues(f"{path}/round_2", voters, Part("chime", 0.8, 0, 3, "G5 C6 E6").cues())
	write_function(f"{path}/cast", f"""
playsound item.bundle.insert ambient @s ~ ~ ~ 1 1.2
playsound block.note_block.bell ambient @s ~ ~ ~ 0.4 {note_pitch("bell", "E6")}
""")
	write_function(f"{path}/last_seconds", "\n".join(
		f"execute if score #voting_timer {ns}.data matches {ticks} run {play(voters, 'block.note_block.harp', 1, note_pitch('harp', note))}"
		for ticks, note in LAST_SECONDS.items()
	))

