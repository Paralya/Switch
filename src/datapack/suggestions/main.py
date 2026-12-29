""" The suggestion book of the lobby: whoever signs it sends an idea, which the operators read with /function switch:suggestions/menu.

Storage switch:suggestions holds `list`, from the oldest, and `drafts`, what each player wrote without signing.
"""
# Imports
from stewbeet import Mem, write_function

from ..competitive.texts import LANGS, dumps, tell
from .menu import button_command, write_menu

# Constants
BOOK_SLOT: str = "hotbar.7"

TEMPLATE: dict[str, str] = {
	"fr": "Succès, bug,\najustement... ?\n\n\nMini-jeu : XXXX\n\n\nMon idée :\n",
	"en": "Achievement, bug,\ntweak... ?\n\n\nMinigame: XXXX\n\n\nMy idea:\n",
}
""" First page of a new book, of 14 lines of about 19 characters. """

BOOK_TEXTS: dict[str, tuple[str, ...]] = {
	"fr": ("Livre de suggestions", "Proposez un succès, un bug à corriger", "ou un ajustement de jeu", "Signez le livre pour l'envoyer"),
	"en": ("Suggestion book", "Suggest an achievement, a bug to fix", "or a tweak to a game", "Sign the book to send it"),
}
""" Name and lore of the book. """

MAX_PAGES: int = 10
MAX_WAITING: int = 5
""" Suggestions a player can have waiting for an operator. """


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:suggestions"
	store: str = f"storage {ns}:suggestions"
	write_menu()
	write_giving()

	write_function(f"{ns}:load", f"""
# Suggestion book
scoreboard objectives add {ns}.trigger.suggestions trigger
execute unless data {store} list run data modify {store} list set value []
execute unless data {store} drafts run data modify {store} drafts set value []
""")

	# /changed, on every change of the inventory of a lobby player, whose book is in its slot
	write_function(f"{path}/changed", f"""
data modify {store} temp set value {{}}
execute store result {store} temp.id int 1 run scoreboard players get @s {ns}.id
data modify {store} temp.book set from entity @s Inventory[{{Slot:{BOOK_SLOT.removeprefix("hotbar.")}b}}].components
execute if items entity @s {BOOK_SLOT} written_book run return run function {path}/sign

data modify {store} temp.pages set from {store} temp.book."minecraft:writable_book_content".pages
function {path}/save_draft with {store} temp
""")

	# /save_draft (macro: id), a book left as it was given has none
	is_new: str = "\n".join(f"""
data modify {store} temp.compared set value [{{raw:{dumps(TEMPLATE[lang])}}}]
execute store success score #differs {ns}.data run data modify {store} temp.compared set from {store} temp.pages
execute if score #differs {ns}.data matches 0 run scoreboard players set #written {ns}.data 0""" for lang in LANGS)
	write_function(f"{path}/save_draft", f"""
$data remove {store} drafts[{{id:$(id)}}]
scoreboard players set #written {ns}.data 0
execute if data {store} temp.pages[0] run scoreboard players set #written {ns}.data 1
{is_new}
execute if score #written {ns}.data matches 0 run return 0

data modify {store} drafts append value {{}}
data modify {store} drafts[-1].id set from {store} temp.id
data modify {store} drafts[-1].pages set from {store} temp.pages
""")

	# /sign, the text stays the draft of the player when it is refused
	write_function(f"{path}/sign", f"""
data modify {store} temp.pages set from {store} temp.book."minecraft:written_book_content".pages
data modify {store} temp.title set from {store} temp.book."minecraft:written_book_content".title.raw
data modify {store} temp.author set from {store} temp.book."minecraft:written_book_content".author
function {path}/save_draft with {store} temp
function {path}/count_waiting with {store} temp

scoreboard players set #sent {ns}.data 0
execute if score #written {ns}.data matches 1 unless data {store} temp.pages[{MAX_PAGES}] unless score #waiting {ns}.data matches {MAX_WAITING}.. run function {path}/send with {store} temp
execute if score #sent {ns}.data matches 0 run function {path}/refuse

tag @s add {ns}.lobby_setup
function {path}/give
tag @s remove {ns}.lobby_setup
""")
	write_function(f"{path}/count_waiting", f"""
$execute store result score #waiting {ns}.data if data {store} list[{{id:$(id),done:0b}}]
""")

	title: dict[str, object] = {"nbt": "temp.title", "storage": f"{ns}:suggestions", "interpret": True, "color": "yellow"}
	write_function(f"{path}/send", f"""
$data remove {store} drafts[{{id:$(id)}}]
scoreboard players set #sent {ns}.data 1
scoreboard players add #suggestions {ns}.id 1
data modify {store} list append value {{done:0b}}
execute store result {store} list[-1].n int 1 run scoreboard players get #suggestions {ns}.id
data modify {store} list[-1].id set from {store} temp.id
data modify {store} list[-1].author set from {store} temp.author
data modify {store} list[-1].title set from {store} temp.title
data modify {store} list[-1].pages set from {store} temp.pages

playsound entity.experience_orb.pickup ambient @s
{tell("@s", ["Merci, votre suggestion est envoyée : ", title], ["Thank you, your suggestion is sent: ", title])}
function {path}/notify with {store} list[-1]
""")

	author: dict[str, object] = {"text": "$(author)", "color": "aqua"}
	def read(label: str, hover: str) -> dict[str, object]:
		return {
			"text": f" [{label}]", "color": "green", "click_event": {"action": "run_command", "command": button_command("$(n)0")},
			"hover_event": {"action": "show_text", "value": hover},
		}
	readers: str = f"@a[tag={ns}.suggestions.reader]"
	write_function(f"{path}/notify", "\n".join(f"${line}" for line in tell(
		readers,
		[author, " a envoyé une suggestion : ", title, read("Lire", "Ouvrir cette suggestion")],
		[author, " sent a suggestion: ", title, read("Read", "Open this suggestion")],
	).splitlines()))

	write_function(f"{path}/refuse", f"""
playsound entity.villager.no ambient @s
execute if score #written {ns}.data matches 0 run return run function {path}/refuse_empty
execute if data {store} temp.pages[{MAX_PAGES}] run return run function {path}/refuse_long
{tell(
	"@s",
	[f"Vous avez déjà {MAX_WAITING} suggestions en attente, votre texte est gardé dans le livre"],
	[f"You already have {MAX_WAITING} suggestions waiting, your text is kept in the book"],
)}
""")
	write_function(f"{path}/refuse_empty", tell("@s", ["Écrivez votre idée dans le livre avant de le signer"], ["Write your idea in the book before you sign it"]))
	write_function(f"{path}/refuse_long", tell(
		"@s",
		[f"{MAX_PAGES} pages au maximum, votre texte est gardé dans le livre"],
		[f"{MAX_PAGES} pages at most, your text is kept in the book"],
	))


def write_giving() -> None:
	""" Write suggestions/give, which puts the book in its slot with the draft of the player, or the template. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:suggestions"
	store: str = f"storage {ns}:suggestions"

	templates: str = "\n".join(
		f"execute if score @s {ns}.lang matches {score} run data modify {store} given.pages set value [{{raw:{dumps(TEMPLATE[lang])}}}]" for score, lang in enumerate(LANGS)
	)
	write_function(f"{path}/give", f"""
data modify {store} given set value {{id:0,pages:[]}}
execute store result {store} given.id int 1 run scoreboard players get @s {ns}.id
{templates}
function {path}/take_draft with {store} given
function {path}/put with {store} given
""")
	write_function(f"{path}/take_draft", f"""
$data modify {store} given.pages set from {store} drafts[{{id:$(id)}}].pages
""")

	def lines(lang: str) -> str:
		name, *lore = BOOK_TEXTS[lang]
		return ",".join((
			f'item_name={dumps({"text": name, "color": "yellow"})}',
			f'lore={dumps([{"text": line, "color": "white", "italic": False} for line in lore])}',
			"tooltip_display={split_lines:false}",
			f'custom_data={{"{ns}":{{lobby_gui:true,suggestion:true}}}}',
		))
	write_function(f"{path}/put", "\n".join(
		f"$item replace entity @s[scores={{{ns}.lang={score}}}] {BOOK_SLOT} with writable_book[{lines(lang)},writable_book_content={{pages:$(pages)}}]"
		for score, lang in enumerate(LANGS)
	))

