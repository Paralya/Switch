""" Messages and dialogs of the session, each written in both languages. """
# Imports
import json
from collections.abc import Sequence

from stewbeet import JsonDict, Mem, TextComponent, write_function

from .definitions import Trigger

# Constants
LANGS: tuple[str, ...] = ("fr", "en")
""" Languages in the order of the score {ns}.lang. """

ATTACHED: str = "@a[tag=!detached]"

QUIET: str = "#D5DCE6"
""" Color of the secondary texts of a menu, light enough for a button and for the world behind a page. """
LIGHT_RED: str = "#FFB0B0"
""" Color of a danger, or of the price or the number that keeps a button from working. """

HEAD: str = '{object:"player",player:{name:"$(name)"}}'
""" SNBT of the head of the player $(name), in a macro line. """


# Functions
def dumps(value: object) -> str:
	return json.dumps(value, ensure_ascii=False)


def per_lang(command: str, **texts: object) -> str:
	""" One line per language, run by the players reading it.

	Args:
		command: Holds TEXT where the text goes, and LANG where the key of the language does.
		texts:   The text of each language, by its key of LANGS.
	"""
	ns: str = Mem.ctx.project_id
	return "\n".join(
		f"execute if score @s {ns}.lang matches {score} run {command.replace('LANG', lang).replace('TEXT', dumps(texts.get(lang)))}" for score, lang in enumerate(LANGS)
	)


def as_macro(commands: str) -> str:
	""" The same commands, each a line of a macro. """
	return "\n".join(f"${line}" for line in commands.splitlines())


def tell(selector: str, fr: Sequence[TextComponent], en: Sequence[TextComponent]) -> str:
	""" A chat message behind the Paralya badge, whose `@s` scores are those of the function's own executor.

	Args:
		selector: "@s" or a selector with arguments.
	"""
	ns: str = Mem.ctx.project_id
	badge: JsonDict = {"nbt": "Paralya", "storage": f"{ns}:main", "interpret": True}
	return "\n".join(
		f"tellraw {with_scores(selector, f'{ns}.lang={score}')} {dumps(['', badge, ' ', *text])}" for score, text in enumerate((fr, en))
	)


def with_scores(selector: str, scores: str) -> str:
	"""
	>>> with_scores("@s", "switch.lang=0")
	'@s[scores={switch.lang=0}]'
	>>> with_scores("@a[tag=!detached]", "switch.lang=0")
	'@a[tag=!detached,scores={switch.lang=0}]'
	"""
	return f"{selector}[scores={{{scores}}}]" if "[" not in selector else f"{selector[:-1]},scores={{{scores}}}]"


def value(name: str) -> JsonDict:
	""" The score of a fake player of the session. """
	return {"score": {"name": name, "objective": f"{Mem.ctx.project_id}.competitive"}, "color": "yellow"}


def points_unit(score: str) -> str:
	""" Commands that set storage temp.unit, which `unit` shows, to the word that goes after a number of points. It is the same in both languages.

	Args:
		score: Holder and objective of the number.
	"""
	unit: str = f"storage {Mem.ctx.project_id}:competitive temp.unit"
	return f'data modify {unit} set value "points"\nexecute if score {score} matches ..1 run data modify {unit} set value "point"'


def unit() -> JsonDict:
	return {"nbt": "temp.unit", "storage": f"{Mem.ctx.project_id}:competitive", "interpret": True}


def refusal(*parts: object) -> JsonDict:
	""" Why something is refused: white behind a red cross, which reads over any part of the map. """
	return {"text": "✘ ", "color": "red", "extra": [{"text": "", "color": "white", "extra": list(parts)}]}


def chat_button(label: str, trigger: int | str, hover: str, color: str = "green") -> JsonDict:
	return {
		"text": f"[{label}]", "color": color,
		"click_event": {"action": "run_command", "command": trigger_command(trigger)},
		"hover_event": {"action": "show_text", "value": hover},
	}


def trigger_command(number: int | str) -> str:
	return f"/trigger {Mem.ctx.project_id}.trigger.competitive set {number}"


def button(label: TextComponent, trigger: int | str, tooltip: TextComponent = "", width: int = 150) -> JsonDict:
	""" A dialog button. """
	return {
		"label": label, "width": width, "action": {"type": "run_command", "command": trigger_command(trigger)},
		**({"tooltip": tooltip} if tooltip else {}),
	}


def dialog(title: TextComponent, body: list[TextComponent], actions: list[JsonDict], columns: int = 2, back: JsonDict | None = None) -> JsonDict:
	""" A dialog that stays open after a click, so that the next one replaces it with the pointer still in place.

	Args:
		body: One paragraph each.
		back: The button at its foot, which closes the dialog by default.
	"""
	return {
		"type": "minecraft:multi_action", "title": {"text": "", "color": "gold", "bold": True, "extra": [title]},
		"body": [message(paragraph) for paragraph in body],
		"actions": actions, "columns": columns, "pause": False, "after_action": "none",
		"exit_action": back if back is not None else button({"translate": "gui.done"}, Trigger.CLOSE_DIALOG),
	}


def message(contents: TextComponent) -> JsonDict:
	""" A paragraph of a dialog. """
	return {"type": "minecraft:plain_message", "width": 400, "contents": contents}


def write_dialog(name: str, fr: JsonDict, en: JsonDict, fill: str = "", source: str = "", before: str = "") -> None:
	""" Write competitive/dialog/<name>, which shows a dialog to the player running it.

	Args:
		fill:   Commands that complete the storage {ns}:competitive dialog before it shows.
		source: Path in that storage of the values its texts name as $(value), none by default.
		before: Commands that fill the source.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/dialog"
	content: str = per_lang(f"data modify storage {ns}:competitive dialog set value TEXT", fr=fr, en=en)
	if source:
		write_function(f"{path}/{name}/texts", as_macro(content))
		content = f"function {path}/{name}/texts with storage {ns}:competitive {source}"
	write_function(f"{path}/{name}/main", f"{before}\n{content}\n{fill}\nfunction {path}/show")


def write_dialog_show() -> None:
	""" Write dialog/show. A page opened at a stand has no main page of the shop to go back to, so the button at its foot closes it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/dialog"
	foot: str = f"storage {ns}:competitive dialog.exit_action"
	opened_at_stall: str = f'execute if score @s {ns}.competitive.at_stall matches 1 if data {foot}.action{{command:"{trigger_command(Trigger.SHOP)}"}}'
	write_function(f"{path}/show", per_lang(
		f"{opened_at_stall} run data modify {foot} set value TEXT", fr=button("Fermer", Trigger.CLOSE_DIALOG), en=button("Close", Trigger.CLOSE_DIALOG),
	) + f"\nfunction {path}/send with storage {ns}:competitive")
	write_function(f"{path}/send", "$dialog show @s $(dialog)")

