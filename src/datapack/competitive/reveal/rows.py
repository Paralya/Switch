""" The rows of the reveal: a bar per game with its name over it, its votes at the end, and a place that follows the ranking.

A game keeps its slot, which its entities have in their tags. The score #row_<slot> is the row it goes to.
What moves is on a spring, which starts slowly, brakes and goes a little too far: #<part>_<slot> goes to #to_<part>_<slot> at the speed #v_<part>_<slot>.
"""
# Imports
from dataclasses import dataclass

from stewbeet import JsonDict, Mem, write_function

from ...shop.shared_memory import icon
from ..board import scaled, spaces
from ..definitions import BOARD_Y, BOARD_Z
from ..signs import on_signs
from ..texts import as_macro, dumps, value
from ..vote import SLOTS
from .definitions import CENTER, FRONT, FULL, LAYOUTS, LEFT, STAGES, WIDTH, Rows


# Classes
@dataclass(frozen=True, kw_only=True)
class Spring:
	""" How a part of a row moves, as percents of each tick: how hard it is pulled, and the speed it keeps. """
	pull: int
	keep: int


# Constants
SPRINGS: dict[str, Spring] = {"place": Spring(pull=8, keep=65), "bar": Spring(pull=20, keep=50), "open": Spring(pull=12, keep=55)}
""" Its place in rows, how full its bar is and how open it is, each in parts of FULL. """

LIT: str = "brightness:{sky:15,block:15}"
STILL: str = "left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]"
FOLLOW_TICKS: int = 2
""" A display takes to reach the place it is given at every tick. """

NUMBER_X: float = WIDTH - 2.75
BADGE_X: float = WIDTH - 0.95
""" Middle of the number of votes and of what last changed it, from the start of a row. """
NAME_DROP: float = 0.37
NUMBER_DROP: float = 0.125
""" How far below the middle of a row its texts start, for a scale of 1. """

PULSE: float = 1.5
PULSE_TICKS: int = 3
""" How much a number swells when its game is hit, and for how long. """

CROSSED: str = "#8E98A8"
""" Color of a game whose votes are cancelled. """


# Functions
def write_rows() -> None:
	write_drawing()
	write_springs()
	write_update()
	write_ranking()


def write_drawing() -> None:
	""" Write reveal/rows/draw, which draws the title and the rows folded, each opening once its #to_open_<slot> is FULL. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/rows"
	competitive: str = f"{ns}.competitive"
	factor: JsonDict = {"nbt": "factor", "storage": f"{ns}:competitive", "interpret": True}

	def title(y: float, scale: float, **words: object) -> str:
		return on_signs((
			f'summon text_display {CENTER} {y} {BOARD_Z} {{Tags:["{competitive}.board","global.ignore.kill","{ns}.reveal.title"],'
			f"background:0,shadow:true,line_width:2000,{LIT},transformation:{scaled(scale)},text:TEXT}}"
		), **words)

	zeros: str = "\n".join(
		f"scoreboard players set #{name}_{slot} {competitive} 0"
		for slot in range(1, SLOTS + 1) for name in ("pulse", "shown", *(f"{prefix}{part}" for part in SPRINGS for prefix in ("", "to_", "v_")))
	)
	write_function(f"{path}/draw", "\n".join((
		title(BOARD_Y[1] - 1.45, 3.2, **{lang: {"text": words, "color": "#FFD24A", "bold": True} for lang, words in (("fr", "RÉSULTAT DU VOTE"), ("en", "RESULT OF THE VOTE"))}),
		title(BOARD_Y[1] - 2, 1.5, **{lang: {"text": word, "color": "#C9CDD6", "extra": [value("#next_game"), ", points x", factor]} for lang, word in (("fr", "Partie "), ("en", "Game "))}),
		zeros,
		f"execute unless data storage {ns}:main selections[{LAYOUTS[0].count}] run return run function {path}/draw_{LAYOUTS[0].count}",
		f"function {path}/draw_{LAYOUTS[1].count}",
	)))
	for index, layout in enumerate(LAYOUTS):
		write_function(f"{path}/draw_{layout.count}", "\n".join((
			f"scoreboard players set #layout {competitive} {index}",
			f'data modify storage {ns}:competitive filler set value "{spaces(WIDTH, layout.scale)}"',
			f"data modify storage {ns}:competitive flight.y set from storage {ns}:competitive flight.rows[{index}]",
			*(
				f"scoreboard players set #place_{row + 1} {competitive} {row * FULL}\nscoreboard players set #to_place_{row + 1} {competitive} {row * FULL}\n" + on_signs(
					f"execute if data storage {ns}:main selections[{row}] positioned {LEFT} {layout.middle(row):.3f} {FRONT} "
					f"run function {path}/draw_row {{slot:{row + 1},index:{row},lang:LANG}}"
				)
				for row in range(layout.count)
			),
		)))

	def tags(part: str) -> str:
		return f'Tags:["{competitive}.board","global.ignore.kill","{ns}.reveal.row","{ns}.reveal.row_$(slot)","{ns}.reveal.{part}","{ns}.reveal.{part}_$(slot)"]'

	def bar(part: str, block: str, light: int) -> str:
		return (
			f'$summon block_display ~ ~ {BOARD_Z - 0.02} {{{tags(part)},teleport_duration:{FOLLOW_TICKS},block_state:"{block}",brightness:{{sky:{light},block:{light}}},'
			f"transformation:{{translation:[0f,0f,0f],{STILL},scale:[0f,0f,0f]}}}}"
		)

	# The second line of a name is as wide as the row, so that its start is known
	text: str = f"teleport_duration:{FOLLOW_TICKS},background:0,shadow:true,line_width:2000,{LIT},transformation:{scaled(0)}"
	write_function(f"{path}/draw_row", f"""
$scoreboard players set #row_$(slot) {competitive} $(index)
{bar("back", "gray_concrete", 7)}
{bar("bar", STAGES[0].block, 15)}
$summon text_display ~{WIDTH / 2 + 0.25} ~ ~ {{{tags("name")},alignment:"left",{text},text:["",{{nbt:"selections[$(index)].display_name_$(lang)",storage:"{ns}:main",interpret:true,color:"white"}},"\\n",{{nbt:"filler",storage:"{ns}:competitive",interpret:true}}]}}
$summon text_display ~{NUMBER_X} ~ ~0.02 {{{tags("number")},{text},text:{{text:"0",bold:true}}}}
$summon text_display ~{BADGE_X} ~ ~0.02 {{{tags("badge")},{text},text:""}}
""")


def write_springs() -> None:
	""" Write reveal/rows/move, run on every tick, which takes each part of the rows closer to where it goes. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/rows"
	competitive: str = f"{ns}.competitive"
	pose: str = f"storage {ns}:competitive temp.pose"
	write_function(f"{path}/move", "\n".join(
		f"execute if data storage {ns}:main selections[{slot - 1}] run function {path}/move_row {{slot:{slot}}}" for slot in range(1, SLOTS + 1)
	))

	def pulled(part: str, spring: Spring) -> str:
		speed: str = f"#v_{part}_$(slot) {competitive}"
		return f"""
$scoreboard players operation #pull {competitive} = #to_{part}_$(slot) {competitive}
$scoreboard players operation #pull {competitive} -= #{part}_$(slot) {competitive}
scoreboard players operation #pull {competitive} *= #{spring.pull} {ns}.data
$scoreboard players operation {speed} *= #{spring.keep} {ns}.data
$scoreboard players operation {speed} += #pull {competitive}
$scoreboard players operation {speed} /= #100 {ns}.data
$scoreboard players operation #{part}_$(slot) {competitive} += {speed}"""

	write_function(f"{path}/move_row", f"""{"".join(pulled(part, spring) for part, spring in SPRINGS.items())}

$data modify {pose}.slot set value $(slot)
$execute unless score #v_place_$(slot) {competitive} matches 0 run function {path}/place {{slot:$(slot)}}
scoreboard players set #moving {competitive} 0
$execute unless score #v_bar_$(slot) {competitive} matches 0 run scoreboard players set #moving {competitive} 1
$execute unless score #v_open_$(slot) {competitive} matches 0 run scoreboard players set #moving {competitive} 2
$execute if score #moving {competitive} matches 1.. run function {path}/pose {{slot:$(slot)}}
""")
	write_function(f"{path}/place", "\n".join(
		f"$execute if score #layout {competitive} matches {index} store result {pose}.drop double {-layout.height / FULL:.9f} run scoreboard players get #place_$(slot) {competitive}\n"
		f"execute if score #layout {competitive} matches {index} run function {path}/place_{layout.count} with {pose}"
		for index, layout in enumerate(LAYOUTS)
	))
	for layout in LAYOUTS:
		write_function(f"{path}/place_{layout.count}", (
			f"$execute as @e[tag={ns}.reveal.row_$(slot)] at @s positioned ~ {layout.first} ~ run tp @s ~ ~$(drop) ~"
		))

	# The texts only follow a row that opens or closes
	write_function(f"{path}/pose", "\n".join(
		f"$execute if score #layout {competitive} matches {index} run function {path}/measure_{layout.count} {{slot:$(slot)}}" for index, layout in enumerate(LAYOUTS)
	) + f"\nfunction {path}/pose_bars with {pose}\nexecute if score #moving {competitive} matches 2 run function {path}/pose_texts with {pose}")
	for layout in LAYOUTS:
		sizes: dict[str, tuple[str, float]] = {
			"wide": ("bar", WIDTH), "tall": ("open", layout.bar), "low": ("open", -layout.bar / 2),
			"size": ("open", layout.scale), "name_low": ("open", -NAME_DROP * layout.scale), "number_low": ("open", -NUMBER_DROP * layout.scale),
		}
		write_function(f"{path}/measure_{layout.count}", "\n".join(
			f"$execute store result {pose}.{name} double {size / FULL:.9f} run scoreboard players get #{part}_$(slot) {competitive}" for name, (part, size) in sizes.items()
		))

	def merge(part: str, translation: str, scale: str) -> str:
		return (
			f"$data merge entity @e[tag={ns}.reveal.{part}_$(slot),limit=1] {{start_interpolation:0,interpolation_duration:{FOLLOW_TICKS},"
			f"transformation:{{translation:[0f,$({translation})f,0f],scale:{scale}}}}}"
		)

	write_function(f"{path}/pose_bars", "\n".join((merge("back", "low", f"[{WIDTH}f,$(tall)f,0.1f]"), merge("bar", "low", "[$(wide)f,$(tall)f,0.22f]"))))
	write_function(f"{path}/pose_texts", "\n".join(
		merge(part, low, "[$(size)f,$(size)f,1f]") for part, low in (("name", "name_low"), ("number", "number_low"), ("badge", "number_low"))
	))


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

$function {path}/measure {{slot:$(slot)}}
$scoreboard players operation #to_bar_$(slot) {competitive} = #width {competitive}
$data modify entity @e[tag={ns}.reveal.bar_$(slot),limit=1] block_state set value "minecraft:$(block)"

$scoreboard players set #pulse_$(slot) {competitive} {PULSE_TICKS}
{swell("$(slot)", PULSE, 1)}
""")
	write_function(f"{path}/measure", f"""
# #width is how full the bar of a game is, in parts of {FULL}
$scoreboard players operation #width {competitive} = #shown_$(slot) {competitive}
scoreboard players operation #width {competitive} *= #{FULL} {ns}.data
scoreboard players operation #width {competitive} /= #peak {competitive}
execute if score #width {competitive} matches ..-1 run scoreboard players set #width {competitive} 0
""")

	# A game whose votes are cancelled keeps the necklace in place of what last changed it
	write_function(f"{path}/cross_out", "\n".join((
		f"$data modify entity @e[tag={ns}.reveal.number_$(slot),limit=1] text set value {{text:'0',color:'{CROSSED}',bold:true}}",
		f"$data modify entity @e[tag={ns}.reveal.badge_$(slot),limit=1] text set value {dumps(['', icon('immunity_necklace')])}",
		as_macro(on_signs(
			f"data modify entity @e[tag={ns}.reveal.name_$(slot),limit=1] text set value "
			f'["",{{nbt:"selections[$(index)].display_name_LANG.text",storage:"{ns}:main",interpret:true,color:"{CROSSED}",strikethrough:true}},"\\n",{{nbt:"filler",storage:"{ns}:competitive",interpret:true}}]'
		)),
	)))
	write_function(f"{path}/calm", "\n".join(
		f"execute if score #pulse_{slot} {competitive} matches 1.. run function {path}/calm_slot {{slot:{slot}}}" for slot in range(1, SLOTS + 1)
	))
	write_function(f"{path}/calm_slot", f"""
$scoreboard players remove #pulse_$(slot) {competitive} 1
$execute if score #pulse_$(slot) {competitive} matches 1.. run return 0
{swell("$(slot)", 1, 5)}
""")


def swell(slot: str, size: float, ticks: int) -> str:
	""" Macro lines that take the number of a game to a part of its size. """
	ns: str = Mem.ctx.project_id

	def scale(layout: Rows) -> str:
		return f"{round(layout.scale * size, 2)}f"

	return "\n".join(
		f"$execute if score #layout {ns}.competitive matches {index} run data merge entity @e[tag={ns}.reveal.number_{slot},limit=1] "
		f"{{start_interpolation:0,interpolation_duration:{ticks},transformation:{{scale:[{scale(layout)},{scale(layout)},1f]}}}}"
		for index, layout in enumerate(LAYOUTS)
	)


def write_ranking() -> None:
	""" Write reveal/rows/rank, which sends each game to its row, the one with the most votes first. """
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
{chr(10).join(f"execute if data storage {ns}:main selections[{slot - 1}] unless score #rank_{slot} {competitive} = #row_{slot} {competitive} run function {path}/send {{slot:{slot}}}" for slot in slots)}
execute if score #moved {competitive} matches 1 as @a[tag=!detached] at @s run playsound minecraft:item.armor.equip_elytra ambient @s ~ ~ ~ 0.8 1.3
""")
	write_function(f"{path}/send", f"""
scoreboard players set #moved {competitive} 1
$scoreboard players operation #row_$(slot) {competitive} = #rank_$(slot) {competitive}
$scoreboard players operation #to_place_$(slot) {competitive} = #rank_$(slot) {competitive}
$scoreboard players operation #to_place_$(slot) {competitive} *= #{FULL} {ns}.data
""")

