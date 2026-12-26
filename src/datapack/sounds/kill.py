""" Sound that confirms a kill to the player who made it. """
# Imports
from stewbeet import Mem, write_function

from ..utils.score import note_pitch


# Functions
def write_kill_sound() -> None:
	write_function(f"{Mem.ctx.project_id}:sounds/kill", f"""
playsound entity.arrow.hit_player ambient @s ~ ~ ~ 0.7 0.75
playsound block.note_block.chime ambient @s ~ ~ ~ 0.7 {note_pitch("chime", "E6")}
playsound block.note_block.chime ambient @s ~ ~ ~ 0.5 {note_pitch("chime", "B6")}
""")

