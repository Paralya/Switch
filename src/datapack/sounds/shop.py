""" Sounds of the shop, each run as the player who clicked. """
# Imports
from stewbeet import Mem, write_function

from ..utils.score import note_pitch


# Functions
def write_shop_sounds() -> None:
	path: str = f"{Mem.ctx.project_id}:sounds/shop"
	write_function(f"{path}/buy", f"""
playsound block.vault.insert_item ambient @s ~ ~ ~ 0.8 1.2
playsound block.note_block.bell ambient @s ~ ~ ~ 0.7 {note_pitch("bell", "E6")}
playsound block.note_block.bell ambient @s ~ ~ ~ 0.5 {note_pitch("bell", "C7")}
""")
	write_function(f"{path}/refused", f"""
playsound block.vault.insert_item_fail ambient @s ~ ~ ~ 1 0.9
playsound block.note_block.bass ambient @s ~ ~ ~ 1 {note_pitch("bass", "C2")}
""")
	write_function(f"{path}/sell", f"""
playsound item.bundle.drop_contents ambient @s ~ ~ ~ 1 1.1
playsound block.note_block.bell ambient @s ~ ~ ~ 0.5 {note_pitch("bell", "G5")}
""")
	write_function(f"{path}/page", "playsound item.book.page_turn ambient @s ~ ~ ~ 1 1")

