""" What the pages and the powers of the things a group owns share: reading what it holds, the refusals, using one and saying so. """
# Imports
from stewbeet import JsonDict, Mem, TextComponent, write_function

from ..history import note, sentence
from ..shop.common import guard
from ..texts import ATTACHED, dumps, message, per_lang, refusal, tell, with_scores
from .definitions import OBJECT_SCORES, Thing

# Constants
NOTICES: dict[str, tuple[str, str]] = {
	"closed": ("Ça s'utilise pendant un vote", "This is used during a vote"),
	"none": ("Votre groupe n'en a pas", "Your group has none"),
	"strengthened": ("Votre vote est déjà renforcé", "Your vote is already strengthened"),
	"boost": ("Les votes de ce jeu sont déjà doublés", "The votes of this game are already doubled"),
	"halve": ("Les votes de ce jeu sont déjà divisés par 2", "The votes of this game are already halved"),
	"immunity": ("Les votes de ce jeu sont déjà annulés", "The votes of this game are already cancelled"),
	"last_game": ("C'est le seul jeu qui reste à ce vote", "It is the only game left in this vote"),
	"cursed": ("Le vote de ce joueur est déjà négatif", "The vote of this player is already negative"),
	"teammate": ("Ce joueur est dans votre groupe", "This player is in your group"),
	"away": ("Ce joueur n'est pas dans la session", "This player is not in the session"),
	"alone": ("Il n'y a pas d'autre groupe", "There is no other group"),
	"penniless": ("Ce groupe n'a aucun point", "This group has no point"),
	"hexed": ("Ce groupe est déjà maudit", "This group is already cursed"),
	"blessed": ("Votre groupe est déjà béni", "Your group is already blessed"),
	"unplayable": ("Ce jeu ne se joue pas à ce nombre de joueurs", "This game cannot be played by this number of players"),
}
""" Why a thing cannot be used, in French then in English. """


# Functions
def write_common() -> None:
	""" Write objects/read, which gives what the player's group holds in #<score>, all of it counted in #owned, objects/use_up and the notices. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"
	owned: list[str] = [name for name in OBJECT_SCORES if name.startswith("own_")]
	write_function(f"{path}/read", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute store result storage {ns}:competitive temp.group int 1 run scoreboard players get #group {ns}.competitive
function {path}/read_group with storage {ns}:competitive temp
scoreboard players set #owned {ns}.competitive 0
{chr(10).join(f"scoreboard players operation #owned {ns}.competitive += #{name} {ns}.competitive" for name in owned)}
""")
	write_function(f"{path}/read_group", "\n".join(
		f"scoreboard players set #{name} {ns}.competitive 0\n$scoreboard players operation #{name} {ns}.competitive += #group_$(group) {ns}.competitive.{name}"
		for name in OBJECT_SCORES
	))
	write_function(f"{path}/use_up", f"$scoreboard players remove #group_$(group) {ns}.competitive.own_$(key) 1")
	for name, (fr, en) in NOTICES.items():
		texts: dict[str, JsonDict] = {lang: message(refusal(text)) for lang, text in (("fr", fr), ("en", en))}
		write_function(f"{path}/notice/{name}", per_lang(f"data modify storage {ns}:competitive temp.notice set value TEXT", **texts))


def refuse(condition: str, notice: str) -> str:
	""" Commands that go back to the page of the things with one of NOTICES. """
	path: str = f"{Mem.ctx.project_id}:competitive/objects"
	return f"execute {condition} run function {path}/notice/{notice}\nexecute {condition} run return run function {path}/main"


def play_guard(thing: Thing) -> str:
	""" First lines of whatever uses a thing, or opens the page where it is aimed. """
	ns: str = Mem.ctx.project_id
	return f"""{guard()}
function {ns}:competitive/shop/is_voting
{refuse(f"if score #voting {ns}.competitive matches 0", "closed")}
function {ns}:competitive/objects/read
{refuse(f"unless score #own_{thing.key} {ns}.competitive matches 1..", "none")}"""


def use(thing: Thing, *, aimed: bool = False, amount: str = "", refund: bool = False) -> str:
	""" Commands that take one off the group of the player running them, and write the deed. The arguments are those of `history.note`. """
	ns: str = Mem.ctx.project_id
	return f"{note(thing.key, aimed=aimed, amount=amount, refund=refund)}\nfunction {ns}:competitive/objects/use_up with storage {ns}:competitive temp.deed"


def tell_group(thing: Thing) -> str:
	""" Commands that tell the group of the player running them, and nobody else, what they used and on what, then close their page. """
	ns: str = Mem.ctx.project_id
	members: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"

	def said(lang: str) -> list[TextComponent]:
		target: JsonDict = {"nbt": f"temp.aimed.{lang}", "storage": f"{ns}:competitive", "interpret": True, "color": "yellow"}
		return [thing.picture, " ", {"selector": "@s", "color": "yellow"}, " ", *sentence(thing.done(lang), target)]

	return f"""{tell(members, said("fr"), said("en"))}
execute as {members} at @s run playsound minecraft:block.enchantment_table.use ambient @s ~ ~ ~ 0.5 1.3
dialog clear @s"""


def group_name(where: str, lang: str) -> JsonDict:
	""" Name of a group in its color, from a copy of its entry of storage {ns}:competitive groups. """
	return {"nbt": f"{where}.label_{lang}", "storage": f"{Mem.ctx.project_id}:competitive", "interpret": True}


def proclaim(thing: Thing, title: tuple[str, str], fr: list[TextComponent], en: list[TextComponent]) -> str:
	""" Commands that tell everyone a thing was used, on the screen and in the chat, run by the player who used it, the `@s` of the texts.

	Args:
		title: The large word, in French then in English.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects/proclaim/{thing.key}"
	write_function(path, f"title {ATTACHED} times 4 50 14")
	for score, (word, text) in enumerate(zip(title, (fr, en), strict=True)):
		readers: str = with_scores(ATTACHED, f"{ns}.lang={score}")
		write_function(path, f"""
title {readers} subtitle {dumps(['', *text])}
title {readers} title {dumps({'text': word, 'color': thing.color, 'bold': True})}
""")
	return f"function {path}\n{tell(ATTACHED, [thing.picture, ' ', *fr], [thing.picture, ' ', *en])}"

