""" The ranking on the big board of the map: one row per group with its flag, its place, the heads and names of its players, its points and a bar.

It is built again at each return to the map, and its displays are spared by the mass kill of the engine.
"""
# Imports
import math
from dataclasses import dataclass

from stewbeet import Mem, write_function

from ..utils.easing import ease_out, steps
from .auction.definitions import EVERY
from .definitions import BOARD_X, BOARD_Y, BOARD_Z, MAX_GROUPS, PODIUM_SPOTS
from .signs import on_signs
from .texts import dumps, value

# Constants
FIRST_ROW: float = 112.55
""" Height of the bottom of the first label. """
MARGIN: float = 0.5
GROWTH_TICKS: int = 48
GROWTH_STEP: int = 4
""" How long the bars take to grow, and each of the straight lines their growth is made of. """

PIXEL: float = 0.025
""" Blocks per pixel of a text display at scale 1. """
SPACE_PIXELS: int = 4
""" Width of a space. """

LABEL_PIXELS: int = 75
NAME_PIXELS: int = 90
""" Width of the place and the points of a row, then of a player's head and name, for a name of 12 letters. """

PLACE_STYLES: tuple[tuple[str, str], ...] = (("gold_block", "#FFD24A"), ("iron_block", "#D6DEE8"), ("copper_block", "#E08A4F"))
""" (block of the bar, color of the texts) of the first three places. """
OTHER_STYLE: tuple[str, str] = ("light_blue_concrete", "#8FC7E8")

BAR_DROP: float = 0.28
BAR_HEIGHT: float = 0.19
""" How far below the start of its row a bar is, and how high, for a row one block high. """

BANNER_WIDTH: float = 0.42
FLAG_HEIGHT: float = 0.6
FLAG_MIDDLE: float = 0.26
""" Blocks a banner takes at the start of a row one block high, then its own height and where its middle is, between the bar of its row and the one above. """


# Classes
@dataclass(frozen=True, kw_only=True)
class Layout:
	""" How the groups spread over the board. """
	columns: int
	rows: int
	""" In each column. """
	height: float
	""" Of a row, in blocks. """
	scale: float
	""" Of its texts. """

	@property
	def groups(self) -> int:
		return self.columns * self.rows

	@property
	def width(self) -> float:
		""" Blocks from the start of a row to its end. """
		return (BOARD_X[1] - BOARD_X[0] - MARGIN * (self.columns + 1)) / self.columns

	def left(self, column: int) -> float:
		return BOARD_X[0] + MARGIN + column * (self.width + MARGIN)

	def names(self, cells: int) -> dict[str, object]:
		""" Macro values of the names of a group, whose texts shrink until they fit beside the points.

		Args:
			cells: How many names there is to fit, a curse or a blessing taking the room of one.
		"""
		banner: float = BANNER_WIDTH * self.height
		scale: float = min(self.scale, (self.width - banner) / PIXEL / (LABEL_PIXELS + NAME_PIXELS * cells))
		drop: float = PIXEL * (10 * scale - 4 * (self.scale - scale))
		indent: str = " " * math.ceil(banner / (PIXEL * scale) / SPACE_PIXELS)
		return {"scale": f"{scale:.3f}", "spaces": spaces(self.width, scale), "indent": indent, "drop": f"{-drop:.3f}"}


LAYOUTS: tuple[Layout, ...] = (
	Layout(columns=1, rows=8, height=1.03, scale=1.7),
	Layout(columns=2, rows=8, height=1.03, scale=1.4),
	Layout(columns=2, rows=12, height=0.64, scale=1.1),
)
""" The first with room for every group is the one drawn. """


# Functions
def spaces(width: float, scale: float) -> str:
	""" As many as it takes to fill some blocks. """
	return " " * round(width / (PIXEL * scale) / SPACE_PIXELS)


def write_board() -> None:
	write_build()
	write_header()
	write_rows()


def write_build() -> None:
	""" Write board/build, which draws the groups unless #hidden, and board/rank, which puts them in order and fills {ns}.competitive.place. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/board"
	store: str = f"storage {ns}:competitive"
	groups: range = range(1, MAX_GROUPS + 1)
	write_function(f"{path}/clear", f"kill @e[tag={ns}.competitive.board]")
	write_function(f"{path}/build", f"""
function {path}/clear
execute in {ns}:game run function {path}/header
scoreboard players set @a {ns}.competitive.place 0
execute if score #state {ns}.competitive matches 1 run return 0
function {path}/rank
execute if score #hidden {ns}.competitive matches 1 run return 0

{chr(10).join(f"execute if score #row {ns}.competitive matches ..{layout.groups} in {ns}:game run return run function {path}/draw_{layout.groups}" for layout in LAYOUTS)}
""")
	write_function(f"{path}/rank", f"""
# Rows of storage temp.rows, from the best group down
data modify {store} temp.rows set value []
{chr(10).join(f"scoreboard players operation #left_{group} {ns}.competitive = #group_{group} {ns}.competitive.points" for group in groups)}
{chr(10).join(f"execute unless data {store} members[{{group:{group}}}] run scoreboard players set #left_{group} {ns}.competitive -1" for group in groups)}
scoreboard players set #row {ns}.competitive 0
scoreboard players set #previous {ns}.competitive -1
function {path}/next_group
""")
	write_function(f"{path}/next_group", f"""
scoreboard players set #best {ns}.competitive -1
{chr(10).join(f"scoreboard players operation #best {ns}.competitive > #left_{group} {ns}.competitive" for group in groups)}
execute if score #best {ns}.competitive matches -1 run return 0
scoreboard players set #group {ns}.competitive 0
{chr(10).join(f"execute if score #group {ns}.competitive matches 0 if score #left_{group} {ns}.competitive = #best {ns}.competitive run scoreboard players set #group {ns}.competitive {group}" for group in groups)}

# Tied groups share their place
execute if score #row {ns}.competitive matches 0 run scoreboard players operation #leader {ns}.competitive = #best {ns}.competitive
scoreboard players add #row {ns}.competitive 1
execute unless score #best {ns}.competitive = #previous {ns}.competitive run scoreboard players operation #place {ns}.competitive = #row {ns}.competitive
scoreboard players operation #previous {ns}.competitive = #best {ns}.competitive
scoreboard players operation @a[predicate={ns}:competitive/same_group] {ns}.competitive.place = #place {ns}.competitive

# The leader fills their bar, and everyone's shows at least a sliver
scoreboard players operation #share {ns}.competitive = #best {ns}.competitive
scoreboard players operation #share {ns}.competitive *= #1000 {ns}.data
execute if score #leader {ns}.competitive matches 1.. run scoreboard players operation #share {ns}.competitive /= #leader {ns}.competitive
scoreboard players operation #share {ns}.competitive > #10 {ns}.data

data modify {store} temp.row set value {{bar:"{OTHER_STYLE[0]}",color:"{OTHER_STYLE[1]}"}}
{chr(10).join(f'execute if score #place {ns}.competitive matches {place} run data modify {store} temp.row merge value {{bar:"{block}",color:"{color}"}}' for place, (block, color) in enumerate(PLACE_STYLES, start=1))}
execute store result {store} temp.row.group int 1 run scoreboard players get #group {ns}.competitive
execute store result {store} temp.row.place int 1 run scoreboard players get #place {ns}.competitive
execute store result {store} temp.row.points int 1 run scoreboard players get #best {ns}.competitive
execute store result {store} temp.row.share int 1 run scoreboard players get #share {ns}.competitive
function {path}/read_members with {store} temp.row
function {ns}:competitive/objects/marks with {store} temp.row
data modify {store} temp.rows append from {store} temp.row
execute if score #row {ns}.competitive matches ..{MAX_GROUPS - 1} run function {path}/next_group
""")
	write_function(f"{path}/read_members", f"""
$scoreboard players set #left_$(group) {ns}.competitive -1
data modify {store} temp.row.members set value []
$data modify {store} temp.row.members append from {store} members[{{group:$(group)}}]
$data modify {store} temp.row.item set from {store} groups.$(group).item
""")


def write_header() -> None:
	""" Write the title of the board and the line below it: the time left and the next auction, or why there is no ranking. """
	ns: str = Mem.ctx.project_id
	center: float = (BOARD_X[0] + BOARD_X[1]) / 2
	state: str = f"if score #state {ns}.competitive matches"
	hidden: str = f"score #hidden {ns}.competitive matches 1"

	def text(y: float, scale: float, condition: str, *contents: object) -> str:
		""" A line in French then in English, summoned under a condition that ends with "run ", or none. """
		french, english = contents
		return on_signs((
			f'{condition}summon text_display {center} {y} {BOARD_Z} {{Tags:["{ns}.competitive.board","global.ignore.kill"],background:0,shadow:true,'
			f"line_width:800,brightness:{{sky:15,block:15}},transformation:{scaled(scale)},text:TEXT}}"
		), fr=french, en=english)

	def quiet(*parts: object) -> dict[str, object]:
		return {"text": "", "color": "#C9CDD6", "extra": list(parts)}

	hours: list[object] = [value("#hours"), "h ", value("#minutes"), "min      "]
	title: float = BOARD_Y[1] - 1.45
	below: float = BOARD_Y[1] - 2.05
	until: str = f"#until_auction {ns}.competitive"
	soon: dict[str, tuple[list[object], list[object]]] = {
		"1": (["Enchère après la prochaine partie"], ["Auction after the next game"]),
		"2..": (["Enchère dans ", value("#until_auction"), " parties"], ["Auction in ", value("#until_auction"), " games"]),
	}
	write_function(f"{ns}:competitive/board/header", "\n".join((
		f"scoreboard players set {until} {EVERY}",
		f"scoreboard players operation {until} -= #since_auction {ns}.competitive",
		f"execute if score {until} matches ..0 run scoreboard players set {until} 1",
		text(title, 3.2, "", *({"text": words, "color": "#FFD24A", "bold": True} for words in ("SESSION COMPÉTITIVE", "COMPETITIVE SESSION"))),
		text(below, 1.4, f"execute {state} 1 run ", quiet("Formez vos groupes"), quiet("Form your groups")),
		*(
			text(below, 1.4, f"execute {state} 2 if score {until} matches {games} run ", quiet("Temps restant : ", *hours, *french), quiet("Time left: ", *hours, *english))
			for games, (french, english) in soon.items()
		),
		text(below, 1.9, f"execute {state} 3 run ", quiet("Classement final"), quiet("Final ranking")).replace("Tags:[", f'Tags:["{ns}.details.legend",'),
		text(110, 2.4, f"execute {state} 2 if {hidden} run ", *({"text": words, "color": "#8FC7E8"} for words in ("Classement caché jusqu'à la fin", "Ranking hidden until the end"))),
	)))


def scaled(scale: float | str) -> str:
	return f"{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[{scale}f,{scale}f,{scale}f],right_rotation:[0f,0f,0f,1f]}}"


def write_rows() -> None:
	""" Write the drawing of the rows for each layout, then the growth of their bars. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/board"
	store: str = f"storage {ns}:competitive"
	board: str = f"{ns}.competitive.board"
	tags: str = f'"{board}","global.ignore.kill"'
	light: str = "brightness:{sky:15,block:15}"

	def bar(layout: Layout, tag: str, block: str, width: str, depth: float) -> str:
		transformation: str = f"translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[{width}f,{layout.height * BAR_HEIGHT:.3f}f,0.02f]"
		return f'summon block_display ~ ~{-layout.height * BAR_DROP:.3f} ~{depth} {{Tags:[{tags}{tag}],block_state:"{block}",{light},transformation:{{{transformation}}}}}'

	for layout in LAYOUTS:
		write_function(f"{path}/draw_{layout.groups}", "\n".join(
			f"execute if data {store} temp.rows[{rank}] positioned {layout.left(rank // layout.rows):.3f} {FIRST_ROW - layout.height * (rank % layout.rows):.3f} {BOARD_Z} "
			f"run function {path}/row_{layout.groups} with {store} temp.rows[{rank}]"
			for rank in range(layout.groups)
		) + f"\nschedule function {path}/grow_{layout.groups}_0 5t replace")

		# The second line of a label holds only spaces as wide as the row, so that its edges are known, and hangs below it
		label: str = f"background:0,shadow:true,line_width:2000,{light}"
		filler: str = f'"\\n{spaces(layout.width, layout.scale)}"'
		middle: str = f"~{layout.width / 2:.3f}"
		sizes: str = "\n".join(
			f"execute if score #cells {ns}.competitive matches {cells} run data modify {store} temp merge value {dumps(layout.names(cells))}"
			for cells in range(1, len(PODIUM_SPOTS) + 2)
		)
		write_function(f"{path}/row_{layout.groups}", f"""
$data modify {store} temp.names set value ["",{{text:"$(place)  ",color:"$(color)",bold:true}}]
$data modify {store} temp.members set value $(members)
$data modify {store} temp.marks set value $(marks)
execute store result score #cells {ns}.competitive if data {store} temp.members[]
execute if data {store} temp.marks[1] run scoreboard players add #cells {ns}.competitive 1
{sizes}
function {path}/add_name with {store} temp.members[0]
function {path}/names_{layout.groups} with {store} temp
$summon item_display ~{BANNER_WIDTH * layout.height / 2:.3f} ~{layout.height * FLAG_MIDDLE:.3f} ~0.05 {{Tags:[{tags}],item:$(item),item_display:"fixed",{light},transformation:{scaled(round(layout.height * FLAG_HEIGHT, 3))}}}
{bar(layout, "", "gray_concrete", f"{layout.width:.3f}", -0.03)}

# At the end, the points and the bar show where the points come from
$execute if score #state {ns}.competitive matches 3 run return run function {ns}:competitive/details/score_{layout.groups} {{group:$(group)}}
$summon text_display {middle} ~{-10 * PIXEL * layout.scale:.3f} ~0.03 {{Tags:[{tags}],alignment:"right",{label},transformation:{scaled(layout.scale)},text:["",$(marks),{{text:"$(points) pts",color:"$(color)",bold:true}},{filler}]}}
${bar(layout, f',"{board}.bar"', "$(bar)", "0.01", 0)}
$scoreboard players set @n[type=block_display,tag={board}.bar] {ns}.competitive.key $(share)
""")
		write_function(f"{path}/names_{layout.groups}", (
			f'$summon text_display {middle} ~$(drop) ~0.03 {{Tags:[{tags}],alignment:"left",{label},transformation:{scaled("$(scale)")},text:["$(indent)",$(names),"\\n$(spaces)"]}}'
		))
		growth: list[tuple[int, float]] = steps(0, GROWTH_TICKS, ease_out, GROWTH_STEP)
		for index, (_, part) in enumerate(growth):
			write_function(f"{path}/grow_{layout.groups}_{index}", f"""
execute as @e[type=block_display,tag={board}.bar] run data merge entity @s {{start_interpolation:0,interpolation_duration:{GROWTH_STEP}}}
execute as @e[type=block_display,tag={board}.bar] store result entity @s transformation.scale[0] float {part * layout.width / 1000:.6f} run scoreboard players get @s {ns}.competitive.key
{f"schedule function {path}/grow_{layout.groups}_{index + 1} {GROWTH_STEP}t replace" if index + 1 < len(growth) else ""}
""")

	write_function(f"{path}/add_name", f"""
$data modify {store} temp.names append value [{{object:"player",player:{{name:"$(name)"}}}},{{text:" $(name)  ",color:"white"}}]
data remove {store} temp.members[0]
execute if data {store} temp.members[0] run function {path}/add_name with {store} temp.members[0]
""")

