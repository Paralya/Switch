""" Where the points of each group come from, shown on the board once the final show is over.

The bar of a group grows one part at a time, from storage temp.rows and the scores #group_<number>. A part that no group has is skipped.
A length is in thousandths of a block.
"""
# Imports
from dataclasses import dataclass

from stewbeet import JsonDict, Mem, write_function

from .board import BAR_DROP, BAR_HEIGHT, LAYOUTS, PIXEL, Layout, scaled, spaces
from .definitions import MAX_GROUPS
from .signs import on_signs
from .texts import ATTACHED, dumps, tell


# Classes
@dataclass(frozen=True, kw_only=True)
class Part:
	""" Points that come from the same place, or that are gone the same way. """
	key: str
	""" Score {ns}.competitive.<key> of the groups. """
	block: str
	""" What its bar is made of. """
	color: str
	""" Of its texts, light enough to read on the board. """
	fr: str
	en: str
	removed: bool = False


# Constants
PARTS: tuple[Part, ...] = (
	Part(key="won", block="light_blue_concrete", color="#8FC7E8", fr="gagnés en jeu", en="won in games"),
	Part(key="taken", block="lime_concrete", color="#8CF03C", fr="volés", en="stolen"),
	Part(key="purchased", block="orange_concrete", color="#FF9A3C", fr="achetés", en="bought"),
	Part(key="converted", block="yellow_concrete", color="#FFE04A", fr="convertis", en="converted"),
	Part(key="lost", block="red_concrete", color="#FF8A8A", fr="perdus", en="lost", removed=True),
)
""" In the order they show. """

FIRST_TICK: int = 120
PART_TICKS: int = 50
""" When the first part grows, once the title of the end is gone, then how long each of them holds the board. """
GROWTH_TICKS: int = 24


# Functions
def write_details() -> None:
	write_measure()
	write_drawing()
	write_show()
	write_own()


def write_measure() -> None:
	""" Write details/measure, run before the board is drawn: what each group has of every part, and #peak, the longest bar. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/details"
	group: str = f"#group_$(group) {ns}.competitive"
	added: list[str] = [part.key for part in PARTS if not part.removed]
	write_function(f"{path}/measure", f"""
scoreboard players set #peak {ns}.competitive 1
{chr(10).join(f"scoreboard players set #any_{part.key} {ns}.competitive 0" for part in PARTS)}
{chr(10).join(f"execute if data storage {ns}:competitive members[{{group:{number}}}] run function {path}/measure_group {{group:{number}}}" for number in range(1, MAX_GROUPS + 1))}
""")
	write_function(f"{path}/measure_group", f"""
$scoreboard players operation {group}.purchased = {group}.bought
$scoreboard players operation {group}.purchased -= {group}.converted
scoreboard players set #sum {ns}.competitive 0
{chr(10).join(f"$scoreboard players operation #sum {ns}.competitive += {group}.{key}" for key in added)}
scoreboard players operation #peak {ns}.competitive > #sum {ns}.competitive
{chr(10).join(f"$scoreboard players operation #any_{part.key} {ns}.competitive > {group}.{part.key}" for part in PARTS)}
""")


def write_drawing() -> None:
	""" Write details/score_<layout> {group}, which draws the empty bars and the number of a row, from the start of it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/details"
	key: str = f"{ns}.competitive.key"
	tags: str = f'"{ns}.competitive.board","global.ignore.kill"'
	light: str = "brightness:{sky:15,block:15}"
	still: str = "left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]"

	def write_layout(layout: Layout) -> None:
		calls: str = "\n".join(
			f'$function {path}/bar_{layout.groups} {{group:$(group),part:"{part.key}",block:"{part.block}",depth:{0.01 + 0.002 * rank:.3f},removed:{int(part.removed)}}}'
			for rank, part in enumerate(PARTS)
		)
		write_function(f"{path}/score_{layout.groups}", f"""
scoreboard players set #from {ns}.competitive 0
{calls}
summon text_display ~{layout.width / 2:.3f} ~{-10 * PIXEL * layout.scale:.3f} ~0.03 {{Tags:[{tags},"{ns}.details.number"],alignment:"right",background:0,shadow:true,line_width:2000,{light},transformation:{scaled(layout.scale)}}}
$scoreboard players set @n[type=text_display,tag={ns}.details.number] {ns}.competitive.group $(group)
data modify storage {ns}:competitive temp.filler set value {{text:"\\n{spaces(layout.width, layout.scale)}"}}
""")
		write_function(f"{path}/bar_{layout.groups}", f"""
$scoreboard players operation #length {ns}.competitive = #group_$(group) {ns}.competitive.$(part)
execute if score #length {ns}.competitive matches ..0 run return 0
scoreboard players set #width {ns}.competitive {round(layout.width * 1000)}
scoreboard players operation #length {ns}.competitive *= #width {ns}.competitive
scoreboard players operation #length {ns}.competitive /= #peak {ns}.competitive

# What a group lost covers the end of its bar
$scoreboard players set #removed {ns}.competitive $(removed)
execute if score #removed {ns}.competitive matches 1 run scoreboard players operation #from {ns}.competitive -= #length {ns}.competitive
$summon block_display ~ ~{-layout.height * BAR_DROP:.3f} ~$(depth) {{Tags:[{tags},"{ns}.details.$(part)","{ns}.details.new"],block_state:"$(block)",{light},transformation:{{translation:[0f,0f,0f],{still},scale:[0.001f,{layout.height * BAR_HEIGHT:.3f}f,0.02f]}}}}
execute as @n[type=block_display,tag={ns}.details.new] run function {path}/place_bar
scoreboard players operation #from {ns}.competitive += #length {ns}.competitive
""")

	for layout in LAYOUTS:
		write_layout(layout)
	write_function(f"{path}/place_bar", f"""
tag @s remove {ns}.details.new
scoreboard players operation @s {key} = #length {ns}.competitive
execute store result entity @s transformation.translation[0] float 0.001 run scoreboard players get #from {ns}.competitive
""")


def write_show() -> None:
	""" Write details/start, then details/part_<rank>, one after the other. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/details"
	key: str = f"{ns}.competitive.key"
	number: str = f"@e[type=text_display,tag={ns}.details.number]"
	filler: JsonDict = {"nbt": "temp.filler", "storage": f"{ns}:competitive", "interpret": True}
	total: list[JsonDict] = [{"score": {"name": "@s", "objective": key}}, {"text": " pts"}]
	write_function(f"{path}/start", f"""
scoreboard players set {number} {key} 0
schedule function {path}/part_0 {FIRST_TICK}t replace
""")

	for rank, part in enumerate(PARTS):
		sign: str = "-" if part.removed else "+"
		gain: JsonDict = {"text": sign, "color": part.color, "extra": [{"score": {"name": "#gain", "objective": f"{ns}.competitive"}}, "   "]}
		legend: dict[str, list[JsonDict]] = {
			lang: [{"text": f"■ {getattr(shown, lang)}      ", "color": shown.color} for shown in PARTS[:rank + 1]] for lang in ("fr", "en")
		}
		write_function(f"{path}/part_{rank}", f"""
execute unless score #state {ns}.competitive matches 3 run return 0
execute if score #any_{part.key} {ns}.competitive matches ..0 run return run function {path}/part_{rank + 1}
{on_signs(f"data modify entity @e[type=text_display,tag={ns}.details.legend,limit=1] text set value TEXT", fr=["", *legend["fr"]], en=["", *legend["en"]])}
execute as @e[type=block_display,tag={ns}.details.{part.key}] run function {path}/grow
execute as {number} run function {path}/add_{part.key}
execute as {ATTACHED} at @s run playsound minecraft:block.note_block.chime ambient @s ~ ~ ~ 0.6 {0.8 + 0.2 * rank:.1f}
schedule function {path}/part_{rank + 1} {PART_TICKS}t replace
""")
		write_function(f"{path}/add_{part.key}", f"""
execute store result storage {ns}:competitive temp.group int 1 run scoreboard players get @s {ns}.competitive.group
function {path}/read_{part.key} with storage {ns}:competitive temp
scoreboard players operation @s {key} {sign}= #gain {ns}.competitive
execute if score #gain {ns}.competitive matches 1.. run return run data modify entity @s text set value {dumps(["", {"text": "", "bold": True, "extra": [gain, *total]}, filler])}
data modify entity @s text set value {dumps(["", {"text": "", "bold": True, "extra": total}, filler])}
""")
		write_function(f"{path}/read_{part.key}", f"$scoreboard players operation #gain {ns}.competitive = #group_$(group) {ns}.competitive.{part.key}")

	write_function(f"{path}/grow", f"""
data merge entity @s {{start_interpolation:0,interpolation_duration:{GROWTH_TICKS}}}
execute store result entity @s transformation.scale[0] float 0.001 run scoreboard players get @s {key}
""")

	# The last words: the total, in the color of the place
	write_function(f"{path}/part_{len(PARTS)}", f"""
execute unless score #state {ns}.competitive matches 3 run return 0
execute as {number} run function {path}/conclude
execute as {ATTACHED} at @s run playsound minecraft:block.note_block.bell ambient @s ~ ~ ~ 0.8 1.6
""")
	write_function(f"{path}/conclude", f"""
execute store result storage {ns}:competitive temp.group int 1 run scoreboard players get @s {ns}.competitive.group
function {path}/read_color with storage {ns}:competitive temp
function {path}/write_total with storage {ns}:competitive temp
""")
	write_function(f"{path}/read_color", f"$data modify storage {ns}:competitive temp.color set from storage {ns}:competitive temp.rows[{{group:$(group)}}].color")
	write_function(f"{path}/write_total", f"$data modify entity @s text set value {dumps(['', {'text': '', 'bold': True, 'color': '$(color)', 'extra': total}, filler])}")


def write_own() -> None:
	""" Write details/tell {group}, what a player reads of the points of their own group. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/details"
	store: str = f"storage {ns}:competitive"

	def listed(lang: str) -> JsonDict:
		return {"nbt": f"temp.parts_{lang}[]", "storage": f"{ns}:competitive", "interpret": True, "separator": ", "}

	lines: list[str] = []
	for part in PARTS:
		score: str = f'{{score:{{name:"#group_$(group)",objective:"{ns}.competitive.{part.key}"}}}}'
		lines += [
			f"$execute if score #group_$(group) {ns}.competitive.{part.key} matches 1.. run data modify {store} temp.parts_{lang} append value "
			f'{{text:"{"-" if part.removed else "+"}",color:"{part.color}",extra:[{score},{{text:" {getattr(part, lang)}",color:"white"}}]}}'
			for lang in ("fr", "en")
		]
	write_function(f"{path}/tell", f"""
data modify {store} temp.parts_fr set value []
data modify {store} temp.parts_en set value []
{chr(10).join(lines)}
{tell("@s", ["Vos points : ", listed("fr")], ["Your points: ", listed("en")])}
""")

