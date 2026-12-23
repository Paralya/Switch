""" The clicks of the shop: a stand has one hitbox, and a click on it buys, or opens a page nobody else sees.

The score {ns}.competitive.at_stall of a player is 1 while they buy at a stand: the answer shows above their hotbar, in place of the main page of the shop.
"""
# Imports
from stewbeet import Mem, write_function

from ..definitions import HOLD_TICKS
from ..objects.definitions import item_snbt
from ..texts import per_lang, value
from ..topaz import TOPAZ
from .definitions import HITBOX
from .displays import COUNTER, shown, tag_list

# Constants
NOTE_TICKS: int = 40
""" How long an answer stays above the hotbar. """

AMBER: int = 0xF08A3C
""" Color of what flies from the buyer to the stand. """
FLIGHT_TICKS: int = 12


# Functions
def write_clicks() -> None:
	""" Write stalls/add_hitbox, as the interaction just summoned, which no selector finds yet in a chunk loaded in the same tick. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"

	def listen(event: str, function: str) -> str:
		return f'$function #bs.interaction:{event} {{run:"function {path}/{function} {{trigger:$(trigger)}}",executor:"source"}}'

	width, height = HITBOX
	write_function(f"{path}/add_hitbox", f"""
data merge entity @s {{Tags:[{tag_list("hitbox")}],width:{width}f,height:{height}f,response:1b}}
{listen("on_right_click", "click")}
{listen("on_left_click", "click")}
{listen("on_hover_enter", "look")}
{listen("on_hover_leave", "look_away")}
""")
	write_click()
	write_answer()


def write_click() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"
	hold: str = f"@s {ns}.competitive.hold"
	write_function(f"{path}/click", f"""
execute if score {hold} matches 1.. run return run scoreboard players set {hold} {HOLD_TICKS}
scoreboard players set {hold} {HOLD_TICKS}

# The prices were seen while looking, unless the click comes first
$execute unless score @s {ns}.competitive.looked_at matches $(trigger) run function {ns}:competitive/shop/prices/see
data remove storage {ns}:competitive temp.notice
scoreboard players set @s {ns}.competitive.at_stall 1
$scoreboard players set @s {ns}.trigger.competitive $(trigger)
function {ns}:competitive/trigger
""")


def write_answer() -> None:
	""" Write stalls/answer, run in place of the main page: why the shop refuses, in storage temp.notice, or that it is done. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/answer", f"""
scoreboard players set @s {ns}.competitive.at_stall 0
scoreboard players set @s {ns}.competitive.note {NOTE_TICKS}
dialog clear @s
execute if data {store} temp.notice run return run function {path}/refuse
{per_lang(
	"title @s actionbar TEXT",
	fr={"text": "C'est acheté ! Il reste ", "color": "green", "extra": [value("#topaz"), TOPAZ, " à votre groupe"]},
	en={"text": "Bought! Your group has ", "color": "green", "extra": [value("#topaz"), TOPAZ, " left"]},
)}
playsound minecraft:item.bundle.insert ambient @s ~ ~ ~ 0.7 1

# Only the buyer sees what they pay
data modify {store} temp.sold set value {{x:0d,z:0d}}
{chr(10).join(f"execute at @s run data modify {store} temp.sold.{axis} set from entity {shown('hitbox', ',sort=nearest,limit=1')} Pos[{rank}]" for rank, axis in ((0, "x"), (2, "z")))}
execute at @s run function {path}/pay with {store} temp.sold
""")
	write_function(f"{path}/refuse", f"""
title @s actionbar {{nbt:"temp.notice.contents",storage:"{ns}:competitive",interpret:true}}
data remove {store} temp.notice
playsound minecraft:block.note_block.bass ambient @s ~ ~ ~ 0.5 0.7
""")

	height: float = COUNTER + 1
	write_function(f"{path}/pay", f"""
$execute anchored eyes positioned ^0.4 ^-0.5 ^1.1 run particle trail{{color:{AMBER},target:[$(x),{height},$(z)],duration:{FLIGHT_TICKS}}} ~ ~ ~ 0.12 0.12 0.12 0 26 force @s
$particle item{{item:{item_snbt("topaz")}}} $(x) {height} $(z) 0.4 0.35 0.2 0.05 14 force @s
""")

