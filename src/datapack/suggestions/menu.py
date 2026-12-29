""" The dialogs where the operators read the suggestions, mark them done and delete them. """
# Imports
from enum import IntEnum

from stewbeet import JsonDict, Mem, TextComponent, write_function

from ...resource_pack.suggestion_page import PAGE_HEIGHT, TEXT_WIDTH
from ..competitive.texts import LIGHT_RED, QUIET, as_macro, dialog, dumps, per_lang

# Constants
INK: str = "#3B2413"
""" Color of the text on the page of a book. """


# Classes
class Page(IntEnum):
	""" Values of {ns}.trigger.suggestions that name no suggestion. """
	WAITING = 1
	DONE = 2
	CLOSE = 3


class Action(IntEnum):
	""" Last digit of the values from 10 on, whose other digits are the number of a suggestion. """
	READ = 0
	FINISH = 1
	REOPEN = 2
	ASK_DELETE = 3
	DELETE = 4


# Functions
def write_menu() -> None:
	""" Write suggestions/menu, which only an operator can run, and suggestions/trigger, which answers every button of the dialogs. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:suggestions"
	store: str = f"storage {ns}:suggestions"
	write_list()
	write_reading()

	write_function(f"{path}/menu", f"""
# The operator also hears of the next suggestions
tag @s add {ns}.suggestions.reader
scoreboard players set #shown {ns}.data 0
function {path}/list/main
""")

	value: str = f"score #value {ns}.data matches"
	write_function(f"{path}/trigger", f"""
scoreboard players operation #value {ns}.data = @s {ns}.trigger.suggestions
scoreboard players set @s {ns}.trigger.suggestions 0
execute unless entity @s[tag={ns}.suggestions.reader] run return fail

execute if {value} {Page.CLOSE} run return run dialog clear @s
scoreboard players set #shown {ns}.data 0
execute if {value} {Page.DONE} run scoreboard players set #shown {ns}.data 1
execute if {value} ..9 run return run function {path}/list/main

data modify {store} view set value {{n:0}}
scoreboard players operation #number {ns}.data = #value {ns}.data
execute store result {store} view.n int 1 run scoreboard players operation #number {ns}.data /= #10 {ns}.data
scoreboard players operation #value {ns}.data %= #10 {ns}.data
function {path}/act with {store} view
""")

	# /act (macro: n), a suggestion another operator deleted leads back to the list
	entry: str = f"{store} list[{{n:$(n)}}]"
	write_function(f"{path}/act", f"""
$execute unless data {entry} run return run function {path}/list/main
$execute store result score #shown {ns}.data run data get {entry}.done
$execute if {value} {Action.FINISH} run data modify {entry}.done set value 1b
$execute if {value} {Action.REOPEN} run data modify {entry}.done set value 0b
$execute if {value} {Action.DELETE} run data remove {entry}
execute unless {value} {Action.READ} unless {value} {Action.ASK_DELETE} run return run function {path}/list/main

$data modify {store} view set from {entry}
execute if {value} {Action.ASK_DELETE} run scoreboard players set #shown {ns}.data 2
function {path}/read/main
""")

	write_function(f"{path}/show", "$dialog show @s $(dialog)")


def write_list() -> None:
	""" Write list/main, the suggestions that wait when #shown is 0 or the done ones when it is 1, the oldest first. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:suggestions"
	store: str = f"storage {ns}:suggestions"

	def page(title: str, waiting: str, done: str, hint: str, close: str, shown_done: bool) -> JsonDict:
		def tab(label: str, count: str, value: Page, color: str, shown: bool) -> JsonDict:
			style: JsonDict = {"color": color, "bold": True} if shown else {"color": QUIET}
			return button({"text": f"{label}  ", **style, "extra": [{"text": count, "color": "white"}]}, value)
		tabs: list[JsonDict] = [
			tab(waiting, "$(waiting)", Page.WAITING, "yellow", not shown_done), tab(f"✔ {done}", "$(done)", Page.DONE, "green", shown_done),
		]
		return dialog(title, [{"text": hint, "color": QUIET}], tabs, back=button(close, Page.CLOSE))

	def texts(shown_done: bool) -> str:
		empty: tuple[str, str] = (
			("Aucune suggestion faite pour l'instant", "No suggestion done yet") if shown_done else ("Tout est traité, bravo", "Nothing left to read, well done")
		)
		hints: str = f"execute unless data {store} view{{{'done' if shown_done else 'waiting'}:0}} run "
		return "\n".join((
			as_macro(per_lang(
				f"data modify {store} dialog set value TEXT",
				fr=page("Suggestions des joueurs", "À traiter", "Faites", empty[0], "Fermer", shown_done),
				en=page("Suggestions of the players", "Waiting", "Done", empty[1], "Close", shown_done),
			)),
			per_lang(
				f"{hints}data modify {store} dialog.body[0].contents.text set value TEXT",
				fr="Survolez une suggestion pour l'aperçu, cliquez pour l'ouvrir", en="Hover a suggestion for a preview, click to open it",
			),
		))
	write_function(f"{path}/list/texts_waiting", texts(shown_done=False))
	write_function(f"{path}/list/texts_done", texts(shown_done=True))

	write_function(f"{path}/list/main", f"""
data modify {store} view set value {{}}
execute store result {store} view.waiting int 1 if data {store} list[{{done:0b}}]
execute store result {store} view.done int 1 if data {store} list[{{done:1b}}]
execute if score #shown {ns}.data matches 0 run function {path}/list/texts_waiting with {store} view
execute if score #shown {ns}.data matches 1 run function {path}/list/texts_done with {store} view

data modify {store} view.rest set from {store} list
execute if data {store} view.rest[0] run function {path}/list/next
function {path}/show with {store}
""")
	write_function(f"{path}/list/next", f"""
execute store result score #done {ns}.data run data get {store} view.rest[0].done
execute if score #done {ns}.data = #shown {ns}.data run function {path}/list/add with {store} view.rest[0]
data remove {store} view.rest[0]
execute if data {store} view.rest[0] run function {path}/list/next
""")

	# /list/add (macro: n), the texts of a player are never part of a macro line of their own
	entry: JsonDict = button(["", player_head(), "  ", {"text": ""}, "  ", {"text": "", "color": "aqua"}], "$(n)0") | {"tooltip": {"text": ""}}
	write_function(f"{path}/list/add", f"""
$data modify {store} dialog.actions append value {dumps(entry)}
data modify {store} dialog.actions[-1].label[1].player.name set from {store} view.rest[0].author
data modify {store} dialog.actions[-1].label[3].text set from {store} view.rest[0].title
data modify {store} dialog.actions[-1].label[5].text set from {store} view.rest[0].author
data modify {store} dialog.actions[-1].tooltip.text set from {store} view.rest[0].pages[0].raw
""")


def write_reading() -> None:
	""" Write read/main, the pages of a suggestion with its buttons, or the last question before a deletion when #shown is 2. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:suggestions"
	store: str = f"storage {ns}:suggestions"

	def page(actions: list[JsonDict], back: JsonDict) -> JsonDict:
		return dialog("", [["", player_head(), "  ", {"text": "", "color": "aqua"}, {"text": "   #$(n)", "color": QUIET}]], actions, back=back)

	def finish(label: str) -> JsonDict:
		return button({"text": f"✔ {label}", "color": "green"}, f"$(n){Action.FINISH}")

	def reopen(label: str) -> JsonDict:
		return button({"text": label, "color": "yellow"}, f"$(n){Action.REOPEN}")

	def ask_delete(label: str) -> JsonDict:
		return button({"text": f"✘ {label}", "color": LIGHT_RED}, f"$(n){Action.ASK_DELETE}")

	def delete(label: str) -> JsonDict:
		return button({"text": f"✘ {label}", "color": LIGHT_RED, "bold": True}, f"$(n){Action.DELETE}")

	views: dict[str, tuple[JsonDict, JsonDict]] = {
		"waiting": (
			page([finish("Fait"), ask_delete("Supprimer")], button("Retour", Page.WAITING)),
			page([finish("Done"), ask_delete("Delete")], button("Back", Page.WAITING)),
		),
		"done": (
			page([reopen("À refaire"), ask_delete("Supprimer")], button("Retour", Page.DONE)),
			page([reopen("To do again"), ask_delete("Delete")], button("Back", Page.DONE)),
		),
		"deleting": (
			page([delete("Supprimer pour de bon")], button("Annuler", "$(n)0")),
			page([delete("Delete for good")], button("Cancel", "$(n)0")),
		),
	}
	for name, (fr, en) in views.items():
		write_function(f"{path}/read/texts_{name}", as_macro(per_lang(f"data modify {store} dialog set value TEXT", fr=fr, en=en)))

	choices: str = "\n".join(
		f"execute if score #shown {ns}.data matches {shown} run function {path}/read/texts_{name} with {store} view" for shown, name in enumerate(views)
	)
	write_function(f"{path}/read/main", f"""
{choices}
data modify {store} dialog.title.extra[0] set from {store} view.title
data modify {store} dialog.body[0].contents[1].player.name set from {store} view.author
data modify {store} dialog.body[0].contents[3].text set from {store} view.author
execute unless score #shown {ns}.data matches 2 run function {path}/read/next_page
function {path}/show with {store}
""")

	paper: JsonDict = {
		"type": "minecraft:item", "item": {"id": "minecraft:paper", "components": {"minecraft:item_model": f"{ns}:gui/suggestion_page"}},
		"width": 1, "height": PAGE_HEIGHT, "show_tooltip": False, "show_decorations": False,
		"description": {"contents": {"text": "", "color": INK, "shadow_color": 0}, "width": TEXT_WIDTH},
	}
	write_function(f"{path}/read/next_page", f"""
data modify {store} dialog.body append value {dumps(paper)}
data modify {store} dialog.body[-1].description.contents.text set from {store} view.pages[0].raw
data remove {store} view.pages[0]
execute if data {store} view.pages[0] run function {path}/read/next_page
""")


def player_head() -> JsonDict:
	""" The head of a player, whose name is still to fill. """
	return {"object": "player", "player": {"name": ""}}


def button_command(value: int | str) -> str:
	return f"/trigger {Mem.ctx.project_id}.trigger.suggestions set {value}"


def button(label: TextComponent, value: int | str) -> JsonDict:
	return {"label": label, "width": 200, "action": {"type": "run_command", "command": button_command(value)}}

