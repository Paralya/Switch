""" What the action bar of a dialogue holds: the pictures of the box and the rows of text, as text components. """
# Imports
import json
from itertools import groupby

from stewbeet import JsonDict, Mem

from ....resource_pack.dialogue.layout import (
	BARS,
	BOX,
	BOX_WIDTH,
	CHOICE_INDENT,
	POINTS,
	ROW_WIDTHS,
	ROWS,
	TEXT_X,
	Motion,
	Strip,
	move,
)
from ...player.columns import text_width
from .definitions import GRAY, WHITE, Npc, Page, Words

type Row = list[tuple[str, str]]
""" Letters, each with its colour. """


# Functions
def wrap(words: Words, rows: int) -> list[Row]:
	""" Cut a text into rows of the box, never before a punctuation mark that French sets apart. """
	left: Row = [(letter, color) for text, color in words for letter in text]
	wrapped: list[Row] = []
	while left:
		assert len(wrapped) < rows, f"{words} takes more than {rows} rows of a dialogue"
		fitting: int = sum(text_width("".join(letter for letter, _ in left[:end + 1])) <= ROW_WIDTHS[len(wrapped)] for end in range(len(left)))
		cut: int = len(left) if fitting == len(left) else max(
			index for index in range(fitting + 1) if left[index][0] == " " and left[index + 1][0] not in ":!?"
		)
		wrapped.append(left[:cut])
		left = left[cut + 1:]
	return wrapped


def text_rows(rows: list[Row], shown: int) -> list[JsonDict]:
	""" The first letters of a text, each row bringing the pen back to the left edge of the box. """
	pieces: list[JsonDict] = []
	for number, row in enumerate(rows):
		pieces.extend(row_text(number, TEXT_X, row[:max(shown, 0)]))
		shown -= len(row)
	return pieces


def row_text(number: int, x: int, row: Row) -> list[JsonDict]:
	ns: str = Mem.ctx.project_id
	if not row:
		return []
	return [
		spaces(x),
		*(
			{"text": "".join(letter for letter, _ in letters), "color": color, "font": f"{ns}:dialogue/row_{number}"}
			for color, letters in groupby(row, key=lambda letter: letter[1])
		),
		spaces(-x - text_width("".join(letter for letter, _ in row))),
	]


def choice_rows(npc: Npc, page: Page, lang: int, pointed: int) -> list[JsonDict]:
	""" The choices on the last rows, the one pointed at on a bar of light. """
	pieces: list[JsonDict] = []
	for index, choice in enumerate(page.choices):
		row, text = ROWS - len(page.choices) + index, choice.texts[lang]
		assert text_width(text) <= ROW_WIDTHS[0] - CHOICE_INDENT, f"'{text}' is too long for a choice"
		if index == pointed:
			pieces.extend((picture(npc.key, BARS[row]), picture(npc.key, POINTS[row], motion=Motion.NUDGE)))
		pieces.extend(row_text(row, TEXT_X + CHOICE_INDENT, [(letter, WHITE if index == pointed else GRAY) for letter in text]))
	return pieces


def still_box(npc: Npc) -> list[JsonDict]:
	return [picture(npc.key, BOX, motion=Motion.REST), stored(npc.key, "face")]


def picture(font: str, strip: Strip, frame: int = 0, motion: Motion | None = None) -> JsonDict:
	return drawn(font) | {"text": strip.text(frame), "color": "#FFFFFF" if motion is None else motion.color()}


def stored(font: str, key: str) -> JsonDict:
	""" A picture the server chose this tick, with its colour: one given here would replace it. """
	return drawn(font) | {"nbt": key, "storage": f"{Mem.ctx.project_id}:npc", "interpret": True}


def spaces(pixels: int) -> JsonDict:
	return drawn("spaces") | {"text": move(pixels)}


def drawn(font: str) -> JsonDict:
	return {"font": f"{Mem.ctx.project_id}:dialogue/{font}", "shadow_color": 0}


def actionbar(*pieces: JsonDict) -> str:
	""" The action bar is centred on its width, which is always that of the box. """
	return f"title @s actionbar {dumps(['', *pieces, spaces(BOX_WIDTH)])}"


def on_tick(tick: int, command: str) -> str:
	return f"execute if score @s {Mem.ctx.project_id}.npc.tick matches {tick} run return run {command}"


def dumps(value: object) -> str:
	return json.dumps(value, ensure_ascii=False, separators=(",", ":"))

