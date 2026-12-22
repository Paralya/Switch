""" Messages and dialogs of the session, each written in both languages. """
# Imports
import json

from stewbeet import JsonDict, Mem, TextComponent, write_function

from .definitions import Trigger

# Constants
LANGS: tuple[str, ...] = ("fr", "en")
""" Languages in the order of the score {ns}.lang. """

ATTACHED: str = "@a[tag=!detached]"

HEAD: str = '{object:"player",player:{name:"$(name)"}}'
""" SNBT of the head of the player $(name), in a macro line. """


# Functions
def dumps(value: object) -> str:
	return json.dumps(value, ensure_ascii=False)


def per_lang(command: str, **texts: object) -> str:
	""" One line per language, run by the players reading it.

	Args:
		command: Holds TEXT where the text goes.
		texts:   The text of each language, by its key of LANGS.
	"""
	ns: str = Mem.ctx.project_id
	return "\n".join(f"execute if score @s {ns}.lang matches {score} run {command.replace('TEXT', dumps(texts[lang]))}" for score, lang in enumerate(LANGS))


def tell(selector: str, fr: list[TextComponent], en: list[TextComponent]) -> str:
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


def write_dialog(name: str, fr: JsonDict, en: JsonDict, fill: str = "", source: str = "") -> None:
	""" Write competitive/dialog/<name>, which shows a dialog to the player running it.

	Args:
		fill:   Commands that complete the storage {ns}:competitive dialog before it shows.
		source: Path in that storage of the values its texts name as $(value), none by default.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/dialog"
	content: str = per_lang(f"data modify storage {ns}:competitive dialog set value TEXT", fr=fr, en=en)
	if source:
		write_function(f"{path}/{name}/texts", content.replace("execute if", "$execute if"))
		content = f"function {path}/{name}/texts with storage {ns}:competitive {source}"
	write_function(f"{path}/{name}/main", f"{content}\n{fill}\nfunction {path}/show with storage {ns}:competitive")


def write_dialog_show() -> None:
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:competitive/dialog/show", "$dialog show @s $(dialog)")

