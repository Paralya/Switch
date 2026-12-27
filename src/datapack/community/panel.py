""" Lobby panel of the community counters: one text display, one line per objective with its value and next tier.

Columns line up through the font switch:community, the default font plus private use characters that only advance by 1 to 128 pixels.
Removing the panel is deleting this file and its call in community/main.py.
"""
# Imports
from beet import Font
from stewbeet import Mem, write_function

from ...resource_pack.intro.text import Glyph, vanilla_glyphs
from .objectives import OBJECTIVES, TIERS, format_number

# Constants
MOST_TIERS: int = max(tier.rank for tier in TIERS)
UUID: str = "20180612-2024-2025-2026-301000000001"
POSITION: str = "6 71.5 6"
REACH: int = 24
""" Distance in blocks within which a player keeps the panel alive. """

GAP: int = 6
""" Pixels between two columns. """

SPACES: dict[int, str] = {2 ** bit: chr(0xE001 + bit) for bit in range(8)}
""" Character of the panel font advancing by each power of two, from 1 to 128 pixels. """

MAX_DIGITS: int = 7
""" Digits of the largest counter the value column fits, 10 000 000 and up being drawn wider. """

SIGNS: dict[str, int] = {"✔": 8, "✘": 7}
""" Pixels the done and missing signs advance by in the Unifont. """


# Functions
def write_panel() -> None:
	ns: str = Mem.ctx.project_id
	Mem.ctx.assets.fonts[f"{ns}:community"] = Font({"providers": [
		{"type": "space", "advances": {char: advance for advance, char in SPACES.items()}},
		{"type": "reference", "id": "minecraft:default"},
	]})

	glyphs: dict[str, Glyph] = vanilla_glyphs()
	def width(text: str) -> int:
		return sum(glyphs[char].advance for char in text)

	def number(digits: int) -> int:
		""" Width of a counter of `digits` digits, grouped by thousands. """
		return width(format_number(10 ** (digits - 1)))

	star_column: int = width(f"★{MOST_TIERS}") + GAP
	label_column: int = max(width(o.label_en) for o in OBJECTIVES) + GAP
	goal_column: int = max(width(f" / {format_number(tier.value)}") for tier in TIERS)
	def line(digits: int) -> int:
		return star_column + label_column + number(digits) + goal_column

	rows: list[str] = [
		f'{{"nbt":"title","storage":"{ns}:community","interpret":true}}',
		*(
			f'"\\n",{{"nbt":"stars.{o.id}","storage":"{ns}:community","interpret":true}}'
			f',{{"nbt":"star_pads.{o.id}","storage":"{ns}:community","interpret":true}}'
			f',{{"text":"{o.label_en}{space(label_column - width(o.label_en))}"}}'
			f',{{"nbt":"pads.{o.id}","storage":"{ns}:community","interpret":true}}'
			f',{{"nbt":"values.{o.id}","storage":"{ns}:community","interpret":true,"color":"yellow"}}'
			f',{{"nbt":"goal.{o.id}","storage":"{ns}:community","interpret":true}}'
			for o in OBJECTIVES
		),
	]

	# The value column is as wide as the largest counter (#widest_digits), so small counters leave no gap before them
	title: str = "★ Community goals ★"
	titles: list[str] = [
		f'execute if score #widest_digits {ns}.community matches {widest} run data modify storage {ns}:community title set value '
		f'{{text:"{space((line(widest) - width(title)) // 2)}{title}{space(line(widest) - (line(widest) - width(title)) // 2 - width(title))}\\n",color:"gold"}}'
		for widest in range(1, MAX_DIGITS + 1)
	]
	write_function(f"{ns}:community/panel/widest", "\n".join((
		f"scoreboard players set #widest {ns}.community 0",
		*(f"scoreboard players operation #widest {ns}.community > #{o.id} {ns}.community" for o in OBJECTIVES),
		*(
			f"execute if score #widest {ns}.community matches {10 ** (digits - 1)}.. run scoreboard players set #widest_digits {ns}.community {digits}"
			for digits in range(1, MAX_DIGITS + 1)
		),
		*titles,
	)))

	pads: str = "\n".join(
		f'execute if score #widest_digits {ns}.community matches {widest} if score #value {ns}.community matches {10 ** (digits - 1) if digits > 1 else 0}..{10 ** digits - 1}'
		f' run data modify storage {ns}:community pad set value {{text:"{space(number(widest) - number(digits))}"}}'
		for widest in range(1, MAX_DIGITS + 1) for digits in range(1, widest + 1)
	)
	write_function(f"{ns}:community/panel/pad", pads)

	write_function(f"{ns}:community/panel/second", f"""
execute store success score #panel_nearby {ns}.data positioned {POSITION} if entity @a[distance=..{REACH}]
execute if score #panel_nearby {ns}.data matches 0 run return run kill {UUID}

execute unless entity {UUID} run summon text_display {POSITION} {{UUID:uuid("{UUID}"),billboard:"vertical",alignment:"left",line_width:1000,default_background:true,Tags:["{ns}.community_panel"]}}
function {ns}:community/panel/widest
""" + "\n".join(f"""
scoreboard players operation #value {ns}.community = #{o.id} {ns}.community
function {ns}:community/format
function {ns}:community/panel/pad
data modify storage {ns}:community values.{o.id} set from storage {ns}:community number
data modify storage {ns}:community pads.{o.id} set from storage {ns}:community pad
data modify storage {ns}:community star_pads.{o.id} set value {{text:"{space(star_column - width("★0"))}"}}
execute if score #tier_{o.id} {ns}.community matches 10.. run data modify storage {ns}:community star_pads.{o.id} set value {{text:"{space(GAP)}"}}""" for o in OBJECTIVES) + f"""

data merge entity {UUID} {{text:[{{"text":"","font":"{ns}:community"}},{",".join(rows)}]}}
""")
	write_function(f"{ns}:lobby/second", f"\n# Community goals panel\nfunction {ns}:community/panel/second")


def mark(sign: str, color: str) -> str:
	""" A bold sign of SIGNS, padded to the width of the widest one so the names after it line up.

	It uses the Unifont, since the packs the server sends put the Twemoji emoji in the default font, whose check mark is dark whatever its color.
	"""
	ns: str = Mem.ctx.project_id
	return (
		f'{{"text":"{sign}","color":"{color}","bold":true,"font":"minecraft:uniform"}},'
		f'{{"text":"{space(max(SIGNS.values()) - SIGNS[sign])}","font":"{ns}:community"}}'
	)


def space(pixels: int) -> str:
	""" Characters of the panel font advancing by exactly `pixels`.

	>>> space(5) == SPACES[1] + SPACES[4]
	True
	"""
	return "".join(char for advance, char in SPACES.items() if pixels & advance)

