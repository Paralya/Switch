""" The shop as players see it on the map: an item turning on each pedestal, its name and price above, and the merchant at the back. """
# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_function

from .texts import dumps, value
from .topaz import TOPAZ, topaz_text


# Classes
@dataclass(frozen=True, kw_only=True)
class Stall:
	""" One pedestal, whose click opens a page of the shop. """
	x: int
	z: int
	item: str
	label: str
	color: str
	page: str
	good: str = ""
	""" Name in START_PRICES of what has a price to show. """


# Constants
STALLS: tuple[Stall, ...] = (
	Stall(x=21, z=-7, item="nether_star", label="+1 point", color="#FFD24A", page="main"),
	Stall(x=29, z=-7, item="book", label="Double vote", color="#8CF03C", page="main", good="double"),
	Stall(x=37, z=-7, item="enchanted_book", label="Triple vote", color="#8CF03C", page="main", good="triple"),
	Stall(x=45, z=-7, item="chest_minecart", label="Dons de Topaz", color="#7FD4FF", page="choose_receiver"),
	Stall(x=21, z=7, item="poisonous_potato", label="Vote négatif", color="#FF4D5E", page="choose_victim", good="curse"),
	Stall(x=29, z=7, item="firework_rocket", label="Votes d'un jeu x2", color="#FF9A3C", page="choose_boosted", good="boost"),
	Stall(x=37, z=7, item="shears", label="Votes d'un jeu / 2", color="#B56BFF", page="choose_halved", good="halve"),
)
HEIGHT: float = 102.5
""" Top of the pedestals. """
MERCHANT: str = "46.5 101 0.5"

TURN_TICKS: int = 10


# Functions
def write_stalls() -> None:
	""" Write stalls/build, run in the dimension of the map, stalls/clear and stalls/tick. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"
	tag: str = f"{ns}.competitive.stall"
	tags: str = f'"{tag}","global.ignore.kill"'
	light: str = "brightness:{sky:15,block:15}"

	def click(position: str, width: float, height: float, page: str) -> str:
		run: str = f"function {ns}:competitive/shop/{page}"
		return f"""summon interaction {position} {{Tags:[{tags},"{tag}.new"],width:{width}f,height:{height}f,response:1b}}
execute as @e[type=interaction,tag={tag}.new] run function #bs.interaction:on_right_click {{run:"{run}",executor:"source"}}
tag @e[tag={tag}.new] remove {tag}.new"""

	stalls: str = "\n".join(
		f"""summon item_display {stall.x + 0.5} {HEIGHT + 0.55} {stall.z + 0.5} {{Tags:[{tags},"{tag}.item"],item:{{id:"minecraft:{stall.item}"}},{light},teleport_duration:{TURN_TICKS},transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f],right_rotation:[0f,0f,0f,1f]}}}}
summon text_display {stall.x + 0.5} {HEIGHT + 1.35} {stall.z + 0.5} {{Tags:[{tags},"{tag}.{stall.good}"],billboard:"vertical",{light},background:0,shadow:true,text:{dumps(label(stall))}}}
{click(f"{stall.x + 0.5} {HEIGHT - 1} {stall.z + 0.5}", 1.6, 2.4, stall.page)}"""
		for stall in STALLS
	)
	merchant: str = f'{{Tags:[{tags}],NoAI:1b,Silent:1b,Invulnerable:1b,Rotation:[90f,0f],CustomName:{dumps({**topaz_text("Boutique Topaz"), "color": "gold"})},CustomNameVisible:1b}}'
	write_function(f"{path}/build", f"""
function {path}/clear
{stalls}
summon wandering_trader {MERCHANT} {merchant}
{click(MERCHANT, 1.2, 2.2, "main")}
""")
	write_function(f"{path}/show_prices", "\n".join(
		f"data modify entity @e[type=text_display,tag={tag}.{stall.good},limit=1] text set value {dumps(label(stall))}" for stall in STALLS if stall.good
	))
	write_function(f"{path}/clear", f"kill @e[tag={tag}]")
	write_function(f"{path}/tick", f"""
execute if score #engine_state {ns}.data matches 3 run return 0
scoreboard players add #turn {ns}.competitive 1
execute if score #turn {ns}.competitive matches ..{TURN_TICKS - 1} run return 0
scoreboard players set #turn {ns}.competitive 0
execute as @e[type=item_display,tag={tag}.item] at @s run tp @s ~ ~ ~ ~18 ~
""")


def label(stall: Stall) -> list[object]:
	name: dict[str, object] = {**topaz_text(stall.label), "color": stall.color, "bold": True}
	return ["", name, "\n", value(f"#price_{stall.good}"), TOPAZ] if stall.good else ["", name]

