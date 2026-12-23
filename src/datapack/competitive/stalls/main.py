""" The shop on the map: eight stands to click, and what turns, rises and changes in them. """
# Imports
from stewbeet import Mem, write_function

from ..objects.definitions import THING
from ..signs import on_signs
from ..texts import LANGS, per_lang, value
from ..topaz import TOPAZ
from .clicks import write_clicks
from .definitions import REACH, SHOP, STANDS
from .displays import GLIDE_TICKS, shown
from .gaze import write_gaze
from .papers import PAPER_STANDS, write_papers
from .scenes import price_text, signs, stand_scene
from .targets import write_targets

# Constants
WELCOME_TICKS: int = 50
""" How long the way to buy stays above the hotbar of a player who comes in, unless they look at something. """

CHECK_TICKS: int = 10
""" Between two looks at who comes in, who leaves and what the others read. """
TURN: float = 3.6
""" Degrees the Topaz at the end of the aisle turns at each move. """


# Functions
def write_stalls() -> None:
	write_build()
	write_tick()
	write_visits()
	write_papers()
	write_targets()
	write_clicks()
	write_gaze()


def write_build() -> None:
	""" Write stalls/build, run in the dimension of the map, stalls/clear, and stalls/show_prices, run when the prices change. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"
	write_function(f"{path}/build", "\n".join((
		f"function {path}/clear", *(command for stand in STANDS for command in stand_scene(stand)), *signs(),
		f"scoreboard players operation #stalls_lang {ns}.competitive = #sign_lang {ns}.competitive",
		f"scoreboard players set #crowd_changed {ns}.competitive 1", f"scoreboard players set #turn {ns}.competitive 0", f"function {path}/lift/reset",
		*(f"scoreboard players set #shop_{key}_active {ns}.data 0" for key in PAPER_STANDS),
	)))
	write_function(f"{path}/clear", f"kill @e[tag={ns}.competitive.stall]\nexecute as @a[tag={ns}.competitive.in_shop] run function {path}/leave")
	write_function(f"{path}/show_prices", "\n".join(
		on_signs(f"data modify entity {shown(f'price.{stand.key}', ',limit=1')} text set value TEXT", **{lang: price_text(stand, lang) for lang in LANGS})
		for stand in STANDS if stand.key in THING
	))


def write_tick() -> None:
	""" Write stalls/tick, run on every tick, and stalls/crowd, which shows the players and the groups again. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"
	turn, beat = f"#turn {ns}.competitive", f"#shop_beat {ns}.competitive"
	looked_at, note = f"{ns}.competitive.looked_at", f"{ns}.competitive.note"

	def every(ticks: int) -> str:
		return f"scoreboard players operation {beat} = {turn}\nscoreboard players operation {beat} %= #{ticks} {ns}.data"

	write_function(f"{path}/tick", f"""
execute if score #engine_state {ns}.data matches 3 run return 0
scoreboard players remove @a[scores={{{ns}.competitive.hold=1..}}] {ns}.competitive.hold 1
scoreboard players remove @a[scores={{{note}=1..}}] {note} 1

scoreboard players add {turn} 1
{every(GLIDE_TICKS)}
execute if score {beat} matches 0 as {shown("turning")} at @s run tp @s ~ ~ ~ ~{TURN} ~
execute if score {beat} matches 0 run function {path}/lift/main
function {path}/papers/main

{every(CHECK_TICKS)}
execute unless score {beat} matches 0 run return 0
execute if score #crowd_changed {ns}.competitive matches 1 in {ns}:game run function {path}/crowd
execute in {ns}:game as @a[tag=!detached,tag=!{ns}.competitive.in_shop,{SHOP}] run function {path}/enter
execute as @a[tag={ns}.competitive.in_shop] at @s unless entity @s[tag=!detached,{SHOP}] run function {path}/leave
execute as @a[tag=!detached,scores={{{looked_at}=1..}}] unless score @s {note} matches 1.. run function {path}/line/main
""")
	write_function(f"{path}/crowd", f"""
scoreboard players set #crowd_changed {ns}.competitive 0
function {path}/players/build
function {path}/groups/build
""")


def write_visits() -> None:
	""" Write stalls/enter and stalls/leave, for a player who walks into the shop or out of it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/stalls"
	write_function(f"{path}/enter", f"""
# Bookshelf stops looking for hovered hitboxes on a tick when it finds none, as while the map loads
schedule function bs.interaction:on_event/process 1t
tag @s add {ns}.competitive.in_shop
attribute @s entity_interaction_range base set {REACH}
execute unless score #state {ns}.competitive matches 2 run return 0
execute unless score @s {ns}.competitive.group matches 1.. run return 0
scoreboard players set @s {ns}.competitive.note {WELCOME_TICKS}
function {ns}:competitive/topaz/read
{per_lang(
	"title @s actionbar TEXT",
	fr={"text": "Cliquez sur un stand pour acheter. Votre groupe possède ", "color": "gold", "extra": [value("#topaz"), TOPAZ]},
	en={"text": "Click a stand to buy. Your group has ", "color": "gold", "extra": [value("#topaz"), TOPAZ]},
)}
""")
	write_function(f"{path}/leave", f"""
tag @s remove {ns}.competitive.in_shop
attribute @s entity_interaction_range base reset
scoreboard players set @s {ns}.competitive.looked_at 0
scoreboard players set @s {ns}.competitive.at_stall 0
""")

