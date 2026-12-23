""" Who used what on whom during a session, kept from the players until its end, when each of them can read all of it.

Storage {ns}:competitive history holds the deeds in order, {key, name, color}, plus what each was aimed at in {fr, en, target_color} and its amount.
A title {key: "game", fr, en} comes before the ones of each vote. Those wait in `pending` until the game starts, as a coup d'état gives back what its vote cost.
"""
# Imports
from stewbeet import JsonDict, Mem, TextComponent, write_function

from .definitions import MAX_GROUPS
from .objects.definitions import THINGS
from .texts import LANGS, QUIET, dumps, message, per_lang, points_unit, tell
from .topaz import TOPAZ, topaz_text

# Constants
OTHER_DEEDS: dict[str, tuple[JsonDict, str, str]] = {
	"gift": (TOPAZ, "donne $(amount)$T à TARGET", "gives $(amount)$T to TARGET"),
	"auction": (TOPAZ, "remporte l'enchère TARGET pour $(amount)$T", "wins the auction TARGET for $(amount)$T"),
}
""" The deeds that use none of THINGS: their picture, then what their player did, in the words of `Thing.done`. """

TITLES: dict[str, tuple[str, str, str]] = {
	"fr": ("Récapitulatif de la session", "Chaque joueur a la couleur de son groupe", "Personne n'a rien joué pendant cette session"),
	"en": ("Recap of the session", "Each player has the color of their group", "Nobody used anything during this session"),
}
""" Title, note under it, and what is there when nothing happened. """


# Functions
def write_history() -> None:
	write_notes()
	write_refund()
	write_recap()


def note(key: str, *, aimed: bool = False, amount: str = "", refund: bool = False) -> str:
	""" Commands that write a deed of the player running them.

	Args:
		aimed:  Whether it has a target, read from the {fr, en, color} of storage temp.aimed.
		amount: The fake player that holds how much it moved.
		refund: Whether a coup d'état gives back the thing used.
	"""
	ns: str = Mem.ctx.project_id
	temp: str = f"storage {ns}:competitive temp"
	lines: list[str] = [f'data modify {temp}.deed set value {{key:"{key}",refund:{int(refund)}b}}']
	if aimed:
		lines += [f"data modify {temp}.deed.{field} set from {temp}.aimed.{source}" for field, source in (("fr", "fr"), ("en", "en"), ("target_color", "color"))]
	if amount:
		score: str = f"{amount} {ns}.competitive"
		lines += [
			f"execute store result {temp}.deed.amount int 1 run scoreboard players get {score}",
			points_unit(score), f"data modify {temp}.deed.unit set from {temp}.unit",
		]
	return "\n".join((*lines, f"function {ns}:competitive/history/note"))


def write_notes() -> None:
	""" Write history/note, which completes a deed, and history/open_game, which files the ones of the vote behind the game it chose. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/history"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/note", f"""
function {ns}:competitive/name
data modify {store} temp.deed.name set from {store} temp.name
execute store result {store} temp.deed.group int 1 run scoreboard players get @s {ns}.competitive.group
function {path}/read_color with {store} temp.deed
data modify {store} pending append from {store} temp.deed
""")
	write_function(f"{path}/read_color", f"$data modify {store} temp.deed.color set from {store} groups.$(group).color")
	write_function(f"{path}/open_game", f"""
$data modify {store} temp.played set from {store} entries[{{key:"$(last)"}}]
execute store result {store} temp.title.number int 1 run scoreboard players get #game {ns}.competitive
{chr(10).join(f"data modify {store} temp.title.{lang} set from {store} temp.played.display_name_{lang}.text" for lang in LANGS)}
function {path}/add_title with {store} temp.title
data modify {store} history append from {store} pending[]
data modify {store} pending set value []
""")
	write_function(f"{path}/add_title", f'$data modify {store} history append value {{key:"game",fr:"Partie $(number) : $(fr)",en:"Game $(number): $(en)"}}')


def write_refund() -> None:
	""" Write history/refund, run when a coup d'état stops the vote: the things used on it go back to their groups. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/history"
	store: str = f"storage {ns}:competitive"
	groups: range = range(1, MAX_GROUPS + 1)
	write_function(f"{path}/refund", f"""
data modify {store} temp.left set value []
data modify {store} temp.left append from {store} pending[{{refund:1b}}]
data remove {store} pending[{{refund:1b}}]
{chr(10).join(f"scoreboard players set #back_{group} {ns}.competitive 0" for group in groups)}
execute if data {store} temp.left[0] run function {path}/give_back with {store} temp.left[0]
{chr(10).join(f"execute if score #back_{group} {ns}.competitive matches 1 run function {path}/tell_back {{group:{group}}}" for group in groups)}
""")
	write_function(f"{path}/give_back", f"""
$scoreboard players add #group_$(group) {ns}.competitive.own_$(key) 1
$scoreboard players set #back_$(group) {ns}.competitive 1
data remove {store} temp.left[0]
execute if data {store} temp.left[0] run function {path}/give_back with {store} temp.left[0]
""")
	write_function(f"{path}/tell_back", f"""
$scoreboard players set #group {ns}.competitive $(group)
{tell(
	f"@a[tag=!detached,predicate={ns}:competitive/same_group]",
	["Le vote s'arrête\nVotre groupe récupère ce qu'il venait d'utiliser"], ["The vote stops\nYour group gets back what it had just used"],
)}
""")


def write_recap() -> None:
	""" Write history/build, run at the end of a session, which makes a dialog of the deeds for each language, and history/show. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/history"
	store: str = f"storage {ns}:competitive"
	empty: dict[str, JsonDict] = {
		lang: {
			"type": "minecraft:notice", "title": {"text": title, "color": "gold", "bold": True}, "pause": False, "after_action": "close",
			"body": [message({"text": colors, "color": QUIET})], "action": {"label": {"translate": "gui.done"}, "width": 150},
		}
		for lang, (title, colors, _) in TITLES.items()
	}
	write_function(f"{path}/build", f"""
data modify {store} recap set value {dumps(empty)}
execute if data {store} pending[{{refund:0b}}] run data modify {store} history append value {{key:"game",fr:"Dernier vote",en:"Last vote"}}
data modify {store} history append from {store} pending[{{refund:0b}}]
data modify {store} temp.left set from {store} history
data remove {store} temp.game
execute if data {store} temp.left[0] run function {path}/next
{chr(10).join(f"execute unless data {store} recap.{lang}.body[1] run data modify {store} recap.{lang}.body append value {dumps(message(nothing))}" for lang, (_, _, nothing) in TITLES.items())}
""")
	write_function(f"{path}/next", f"""
data modify {store} temp.deed set from {store} temp.left[0]
execute if data {store} temp.deed{{key:"game"}} run data modify {store} temp.game set from {store} temp.deed
execute unless data {store} temp.deed{{key:"game"}} run function {path}/add with {store} temp.deed
data remove {store} temp.left[0]
execute if data {store} temp.left[0] run function {path}/next
""")

	# A game nobody used anything on stays out of the recap
	write_function(f"{path}/add", f"""
execute if data {store} temp.game run function {path}/add_game with {store} temp.game
$function {path}/add_$(key) with {store} temp.deed
""")
	write_function(f"{path}/add_game", "\n".join((
		*(
			f"$data modify {store} recap.{lang}.body append value {dumps(message(['', {'text': f'$({lang})', 'color': 'gold', 'bold': True}]))}" for lang in LANGS
		),
		f"data remove {store} temp.game",
	)))
	deeds: dict[str, tuple[JsonDict, str, str]] = {**{thing.key: (thing.picture, thing.done_fr, thing.done_en) for thing in THINGS}, **OTHER_DEEDS}
	for key, (picture, *sentences) in deeds.items():
		write_function(f"{path}/add_{key}", "\n".join(
			f"$data modify {store} recap.{lang}.body[-1].contents append value "
			+ dumps({"text": "\n", "extra": [picture, {"text": " $(name) ", "color": "$(color)"}, *sentence(text, {"text": f"$({lang})", "color": "$(target_color)"})]})
			for lang, text in zip(LANGS, sentences, strict=True)
		))

	write_function(f"{path}/show", f"""
execute if score #state {ns}.competitive matches 1..2 run return fail
execute unless data {store} recap run return fail
title @s clear
{per_lang(f"data modify {store} dialog set from {store} recap.LANG")}
function {ns}:competitive/dialog/send with {store}
""")


def sentence(text: str, target: TextComponent) -> list[TextComponent]:
	""" The parts of what a player did, TARGET being replaced.

	>>> sentence("curses TARGET", "Red"), sentence("doubles their own vote", "")
	([{'text': 'curses '}, 'Red'], [{'text': 'doubles their own vote'}])
	"""
	before, aimed, after = text.partition("TARGET")
	return [topaz_text(before), *([target] if aimed else []), *([topaz_text(after)] if after else [])]

