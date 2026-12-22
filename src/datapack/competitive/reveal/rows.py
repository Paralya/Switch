""" The rows of the reveal: a bar per game with its name over it, its votes at the end, and a place that follows the ranking.

A game keeps its slot, which its entities have in their tags. The score #row_<slot> is the row it is drawn at.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..board import scaled, spaces
from ..definitions import BOARD_Y, BOARD_Z
from ..texts import dumps, value
from ..vote import SLOTS
from .definitions import CENTER, FRONT, LAYOUTS, LEFT, STAGES, WIDTH, Rows

# Constants
LIT: str = "brightness:{sky:15,block:15}"
STILL: str = "left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]"
SLIDE_TICKS: int = 8

NUMBER_X: float = WIDTH - 2.75
BADGE_X: float = WIDTH - 0.95
""" Middle of the number of votes and of what last changed it, from the start of a row. """

PULSE: float = 1.5
PULSE_TICKS: int = 3
""" How much a number swells when its game is hit, and for how long. """


# Functions
def write_rows() -> None:
	write_drawing()
	write_update()
	write_ranking()


def write_drawing() -> None:
	""" Write reveal/rows/draw, which draws the title and the rows folded, and reveal/rows/unfold, which opens the one of a slot. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/rows"
	factor: JsonDict = {"nbt": "factor", "storage": f"{ns}:competitive", "interpret": True}

	def title(y: float, scale: float, content: object) -> str:
		return (
			f'summon text_display {CENTER} {y} {BOARD_Z} {{Tags:["{ns}.competitive.board","global.ignore.kill","{ns}.reveal.row"],'
			f"background:0,shadow:true,line_width:2000,{LIT},transformation:{scaled(scale)},text:{dumps(content)}}}"
		)

	write_function(f"{path}/draw", "\n".join((
		title(BOARD_Y[1] - 1.45, 3.2, {"text": "RÉSULTAT DU VOTE", "color": "#FFD24A", "bold": True}),
		title(BOARD_Y[1] - 2, 1.5, {"text": "Partie ", "color": "#C9CDD6", "extra": [value("#next_game"), ", points x", factor]}),
		*(f"scoreboard players set #pulse_{slot} {ns}.competitive 0\nscoreboard players set #shown_{slot} {ns}.competitive 0" for slot in range(1, SLOTS + 1)),
		f"execute unless data storage {ns}:main selections[{LAYOUTS[0].count}] run return run function {path}/draw_{LAYOUTS[0].count}",
		f"function {path}/draw_{LAYOUTS[1].count}",
	)))
	for index, layout in enumerate(LAYOUTS):
		write_function(f"{path}/draw_{layout.count}", "\n".join((
			f"scoreboard players set #layout {ns}.competitive {index}",
			f"scoreboard players set #row_height {ns}.competitive {round(layout.height * 100)}",
			f'data modify storage {ns}:competitive filler set value "{spaces(WIDTH, layout.scale)}"',
			f"data modify storage {ns}:competitive flight.y set from storage {ns}:competitive flight.rows[{index}]",
			*(
				f"execute if data storage {ns}:main selections[{row}] positioned {LEFT} {layout.middle(row):.3f} {FRONT} "
				f"run function {path}/draw_row_{layout.count} {{slot:{row + 1},index:{row}}}"
				for row in range(layout.count)
			),
		)))
		write_row(layout)

	write_function(f"{path}/unfold", "\n".join(
		f"$execute if score #layout {ns}.competitive matches {index} run function {path}/unfold_{layout.count} {{slot:$(slot)}}" for index, layout in enumerate(LAYOUTS)
	))


def write_row(layout: Rows) -> None:
	""" Write the summons of a row of a layout, closed on its middle line, then what opens it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/rows"
	text: str = f"teleport_duration:{SLIDE_TICKS},background:0,shadow:true,line_width:2000,{LIT}"
	closed: str = f"transformation:{scaled(0)}"

	def tags(part: str) -> str:
		return f'Tags:["{ns}.competitive.board","global.ignore.kill","{ns}.reveal.row","{ns}.reveal.row_$(slot)","{ns}.reveal.{part}","{ns}.reveal.{part}_$(slot)"]'

	def bar(part: str, block: str, light: int, depth: float, width: float) -> str:
		return (
			f'$summon block_display ~ ~ {BOARD_Z - 0.02} {{{tags(part)},teleport_duration:{SLIDE_TICKS},block_state:"{block}",brightness:{{sky:{light},block:{light}}},'
			f"transformation:{{translation:[0f,0f,0f],{STILL},scale:[{width}f,0f,{depth}f]}}}}"
		)

	# The second line of a name is as wide as the row, so that its start is known
	write_function(f"{path}/draw_row_{layout.count}", f"""
$scoreboard players set #row_$(slot) {ns}.competitive $(index)
{bar("back", "gray_concrete", 7, 0.1, WIDTH)}
{bar("bar", STAGES[0].block, 15, 0.22, 0)}
$summon text_display ~{WIDTH / 2 + 0.25} ~{-0.37 * layout.scale:.3f} ~ {{{tags("name")},alignment:"left",{text},{closed},text:["",{{nbt:"selections[$(index)].display_name_fr",storage:"{ns}:main",interpret:true,color:"white"}},"\\n",{{nbt:"filler",storage:"{ns}:competitive",interpret:true}}]}}
$summon text_display ~{NUMBER_X} ~{-0.125 * layout.scale:.3f} ~0.02 {{{tags("number")},{text},{closed},text:{{text:"0",bold:true}}}}
$summon text_display ~{BADGE_X} ~{-0.125 * layout.scale:.3f} ~0.02 {{{tags("badge")},{text},{closed},text:""}}
""")

	texts: str = f"{{start_interpolation:0,interpolation_duration:6,transformation:{{scale:[{layout.scale}f,{layout.scale}f,{layout.scale}f]}}}}"
	bars: str = f"transformation:{{translation:[0f,{-layout.bar / 2:.3f}f,0f]}}"
	write_function(f"{path}/unfold_{layout.count}", "\n".join((
		*(f"$data merge entity @e[tag={ns}.reveal.{part}_$(slot),limit=1] {texts}" for part in ("name", "number", "badge")),
		*(
			f"$data merge entity @e[tag={ns}.reveal.{part}_$(slot),limit=1] {{start_interpolation:0,interpolation_duration:6,{bars}}}\n"
			f"$data modify entity @e[tag={ns}.reveal.{part}_$(slot),limit=1] transformation.scale[1] set value {layout.bar}f"
			for part in ("back", "bar")
		),
	)))


def write_update() -> None:
	""" Write reveal/rows/update, which shows the votes #shown_<slot> and the badge of a hit, and reveal/rows/calm, run each tick after it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/rows"
	competitive: str = f"{ns}.competitive"
	write_function(f"{path}/update", f"""
$scoreboard players operation #shown {competitive} = #shown_$(slot) {competitive}
$scoreboard players operation #delta {competitive} = #shown_$(slot) {competitive}
$scoreboard players operation #delta {competitive} -= #$(before)_$(slot) {competitive}.tally
$data modify entity @e[tag={ns}.reveal.number_$(slot),limit=1] text set value {{score:{{name:"#shown",objective:"{competitive}"}},bold:true}}
$data modify entity @e[tag={ns}.reveal.badge_$(slot),limit=1] text set value {{text:"",color:"$(color)",bold:true,extra:[$(badge)]}}

# The bar, whose width is in thousandths of the row
$function {path}/measure {{slot:$(slot)}}
$data modify entity @e[tag={ns}.reveal.bar_$(slot),limit=1] block_state set value "minecraft:$(block)"
$execute as @e[tag={ns}.reveal.bar_$(slot)] run function {path}/grow

$scoreboard players set #pulse_$(slot) {competitive} {PULSE_TICKS}
{chr(10).join(
	f'$execute if score #layout {competitive} matches {index} run data merge entity @e[tag={ns}.reveal.number_$(slot),limit=1] '
	f"{{start_interpolation:0,interpolation_duration:1,transformation:{{scale:[{layout.scale * PULSE:.2f}f,{layout.scale * PULSE:.2f}f,1f]}}}}"
	for index, layout in enumerate(LAYOUTS)
)}
""")
	write_function(f"{path}/measure", f"""
$scoreboard players operation #width {competitive} = #shown_$(slot) {competitive}
scoreboard players operation #width {competitive} *= #1000 {ns}.data
scoreboard players operation #width {competitive} /= #peak {competitive}
execute if score #width {competitive} matches ..-1 run scoreboard players set #width {competitive} 0
""")
	write_function(f"{path}/grow", f"""
data merge entity @s {{start_interpolation:0,interpolation_duration:4}}
execute store result entity @s transformation.scale[0] float {WIDTH / 1000:.6f} run scoreboard players get #width {competitive}
""")
	write_function(f"{path}/calm", "\n".join(
		f"execute if score #pulse_{slot} {competitive} matches 1.. run function {path}/calm_slot {{slot:{slot}}}" for slot in range(1, SLOTS + 1)
	))
	write_function(f"{path}/calm_slot", "\n".join((
		f"$scoreboard players remove #pulse_$(slot) {competitive} 1",
		*(
			f"$execute if score #pulse_$(slot) {competitive} matches 0 if score #layout {competitive} matches {index} run data merge entity "
			f"@e[tag={ns}.reveal.number_$(slot),limit=1] {{start_interpolation:0,interpolation_duration:4,transformation:{{scale:[{layout.scale}f,{layout.scale}f,1f]}}}}"
			for index, layout in enumerate(LAYOUTS)
		),
	)))


def write_ranking() -> None:
	""" Write reveal/rows/rank, which slides each game to its row, the one with the most votes first. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/rows"
	competitive: str = f"{ns}.competitive"
	slots: range = range(1, SLOTS + 1)
	above: str = "\n".join(
		f"execute if data storage {ns}:main selections[{max(slot, other) - 1}] if score #shown_{other} {competitive} {'>=' if other < slot else '>'} #shown_{slot} {competitive} "
		f"run scoreboard players add #rank_{slot} {competitive} 1"
		for slot in slots for other in slots if other != slot
	)
	write_function(f"{path}/rank", f"""
{chr(10).join(f"scoreboard players set #rank_{slot} {competitive} 0" for slot in slots)}
{above}
scoreboard players set #moved {competitive} 0
{chr(10).join(f"execute if data storage {ns}:main selections[{slot - 1}] unless score #rank_{slot} {competitive} = #row_{slot} {competitive} run function {path}/move {{slot:{slot}}}" for slot in slots)}
execute if score #moved {competitive} matches 1 as @a[tag=!detached] at @s run playsound minecraft:item.armor.equip_elytra ambient @s ~ ~ ~ 0.8 1.3
""")
	write_function(f"{path}/move", f"""
scoreboard players set #moved {competitive} 1
$scoreboard players operation #rise {competitive} = #row_$(slot) {competitive}
$scoreboard players operation #rise {competitive} -= #rank_$(slot) {competitive}
$scoreboard players operation #row_$(slot) {competitive} = #rank_$(slot) {competitive}
$data modify storage {ns}:competitive temp.move set value {{slot:$(slot)}}
scoreboard players operation #rise {competitive} *= #row_height {competitive}
execute store result storage {ns}:competitive temp.move.rise double 0.01 run scoreboard players get #rise {competitive}
function {path}/slide with storage {ns}:competitive temp.move
""")
	write_function(f"{path}/slide", f"$execute as @e[tag={ns}.reveal.row_$(slot)] at @s run tp @s ~ ~$(rise) ~")

