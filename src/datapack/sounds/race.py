""" Sounds of a race, each run as the driver and heard by them alone. """
# Imports
from stewbeet import Mem, write_function

from ..utils.score import note_pitch

# Constants
CLIMB: tuple[str, ...] = ("G5", "A5", "C6", "D6", "E6", "G6", "A6", "C7", "D7", "E7")
""" Notes of the checkpoints along a lap, spread over however many the track has. """


# Functions
def write_race_sounds() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:sounds/race"

	climb: str = "\n".join(
		f"execute if score #climb {ns}.data matches {step} run playsound block.note_block.bell ambient @s ~ ~ ~ 1 {note_pitch('bell', note)}"
		for step, note in enumerate(CLIMB)
	)
	write_function(f"{path}/checkpoint", f"""
scoreboard players operation #climb {ns}.data = @s {ns}.checkpoint
scoreboard players operation #climb {ns}.data *= #10 {ns}.data
scoreboard players operation #climb {ns}.data /= #total_checkpoints {ns}.data
{climb}
""")

	chord: str = "\n".join(f"playsound block.note_block.bell ambient @s ~ ~ ~ 0.8 {note_pitch('bell', note)}" for note in ("C6", "E6", "G6", "C7"))
	write_function(f"{path}/lap", f"""
{chord}
execute if score @s {ns}.lap > #total_laps {ns}.data run return run playsound ui.toast.challenge_complete ambient @s ~ ~ ~ 0.8 1
playsound item.goat_horn.sound.1 ambient @s ~ ~ ~ 0.5 1
execute if score @s {ns}.lap = #total_laps {ns}.data run playsound block.bell.use ambient @s ~ ~ ~ 1 1.2
""")

