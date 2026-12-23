""" The page of the things a group owns, then the ones where one is aimed at a game, a player or a group. """
# Imports
from itertools import chain, zip_longest

from stewbeet import JsonDict, Mem, write_function

from ..definitions import MAX_GROUPS, Trigger
from ..texts import HEAD, LANGS, LIGHT_RED, QUIET, as_macro, button, dialog, dumps, message, per_lang, trigger_command, write_dialog
from ..topaz import topaz_text
from ..vote import SLOTS
from .common import play_guard, refuse
from .definitions import EFFECT_GAMES, GOODS, OBJECTS, THING, THINGS
from .votes import ON_GAMES

# Constants
INTRO: dict[str, tuple[str, str]] = {
	"fr": ("Chaque membre du groupe peut les utiliser, au vote de son choix", "À gauche ce qui s'achète, à droite ce qui se gagne aux enchères\nCe qui reste à la fin de la session est perdu"),
	"en": ("Each member of the group can use them, at the vote of their choice", "On the left what is bought, on the right what is won at the auctions\nWhat is left at the end of the session is lost"),
}

STATES: dict[str, tuple[str, str, str]] = {
	"hexed": ("#B56BFF", "Votre groupe est maudit. Parties restantes : ", "Your group is cursed. Games left: "),
	"blessed": ("#FFE04A", "Votre groupe est béni. Parties restantes : ", "Your group is blessed. Games left: "),
}
""" (color, French, English) of what lasts on a group, said under the introduction. """

QUESTIONS: dict[str, tuple[str, str]] = {
	"curse": ("Quel vote rendre négatif ?", "Whose vote do you turn negative?"),
	"boost": ("Les votes de quel jeu doubler ?", "Which game's votes do you double?"),
	"halve": ("Les votes de quel jeu diviser par 2 ?", "Which game's votes do you halve?"),
	"immunity": ("Quel jeu ne sera pas joué ?", "Which game will not be played?"),
	"theft": ("À quel groupe prendre des points ?", "Which group do you take points from?"),
	"hex": (f"Quel groupe maudire pendant {EFFECT_GAMES} parties ?", f"Which group do you curse for {EFFECT_GAMES} games?"),
	"coup": ("Quel jeu voulez-vous lancer ?", "Which game do you want to launch?"),
}
""" What the page of each thing that has a target asks. """


# Functions
def write_pages() -> None:
	write_main_page()
	write_targets()
	write_game_button()
	write_group_list()


def write_main_page() -> None:
	""" Write objects/main, the page every button of the things comes back to, and objects/play, what these buttons do. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"
	store: str = f"storage {ns}:competitive"

	def page(lang: str) -> JsonDict:
		rank: int = LANGS.index(lang)
		colon: str = (" : ", ": ")[rank]
		return dialog({"fr": "Vos objets", "en": "Your objects"}[lang], [*INTRO[lang]], [
			button({"text": "", "extra": [
				thing.picture, f" {thing.name(lang)}{colon}", {"text": f"$({thing.key})", "color": f"$({thing.key}_color)"},
			]}, Trigger.PLAY + THINGS.index(thing), thing.rule(lang), 190)
			for thing in chain.from_iterable(zip_longest(GOODS, OBJECTS)) if thing
		], 2, button(topaz_text(("Boutique Topaz", "Topaz shop")[rank]), Trigger.SHOP))

	write_function(f"{path}/main", f"""
execute unless score #state {ns}.competitive matches 2 run return run function {ns}:competitive/shop/main
execute unless score @s {ns}.competitive.group matches 1.. run return run function {ns}:competitive/shop/main
function {path}/read
function {ns}:competitive/shop/is_voting
{chr(10).join(
	f'execute store result {store} temp.objects.{thing.key} int 1 run scoreboard players get #own_{thing.key} {ns}.competitive{chr(10)}'
	f'data modify {store} temp.objects.{thing.key}_color set value "{LIGHT_RED}"{chr(10)}'
	f'execute if score #voting {ns}.competitive matches 1 if score #own_{thing.key} {ns}.competitive matches 1.. run data modify {store} temp.objects.{thing.key}_color set value "yellow"'
	for thing in THINGS
)}
{chr(10).join(f"execute store result {store} temp.objects.{state} int 1 run scoreboard players get #{state} {ns}.competitive" for state in STATES)}
function {ns}:competitive/dialog/objects/main
""")
	write_dialog("objects", fr=page("fr"), en=page("en"), source="temp.objects", fill=f"function {path}/add_states with {store} temp.objects\nfunction {ns}:competitive/shop/add_notice")
	write_function(f"{path}/add_states", "\n".join(
		f"$execute if score #{state} {ns}.competitive matches 1.. if score @s {ns}.lang matches {score} run data modify {store} dialog.body append value {dumps(message({'text': f'{text}$({state})', 'color': color}))}"
		for state, (color, *texts) in STATES.items() for score, text in enumerate(texts)
	))
	write_function(f"{path}/play", "\n".join(
		f"execute if score #value {ns}.competitive matches {Trigger.PLAY + rank} run return run function {path}/{'choose' if thing.key in QUESTIONS else 'use'}_{thing.key}"
		for rank, thing in enumerate(THINGS)
	))


def write_targets() -> None:
	""" Write objects/choose_<key> for each of QUESTIONS, whose buttons are added when they open. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"
	others: str = f"function {ns}:competitive/dialog/players/count_others\n{refuse(f'if score #others {ns}.competitive matches 0', 'alone')}"

	def page(key: str, fill: str, *, guard: str = "", columns: int = 2, back: Trigger = Trigger.OBJECTS, foot: tuple[str, str] = ("Retour", "Back")) -> None:
		thing = THING[key]
		dialogs: dict[str, JsonDict] = {
			lang: dialog({"text": "", "extra": [thing.picture, " ", thing.name(lang)]}, [QUESTIONS[key][rank]], [], columns, button(foot[rank], back)) for rank, lang in enumerate(LANGS)
		}
		write_dialog(f"choose_{key}", dialogs["fr"], dialogs["en"], fill=fill)
		write_function(f"{path}/choose_{key}", f"{play_guard(thing)}\n{guard}\nfunction {ns}:competitive/dialog/choose_{key}/main")

	# The shop opens this one right after the purchase
	page(
		"curse", f'function {ns}:competitive/dialog/players/list_others {{color:"yellow",base:{Trigger.CURSE}}}',
		guard=others, back=Trigger.CLOSE_DIALOG, foot=("Le garder pour plus tard", "Keep it for later"),
	)
	for key, trigger in ON_GAMES.items():
		page(key, "\n".join(
			f"execute if data storage {ns}:main selections[{slot - 1}] run function {path}/add_game {{index:{slot - 1},trigger:{trigger + slot}}}" for slot in range(1, SLOTS + 1)
		))
	for key, base in (("theft", Trigger.ROB), ("hex", Trigger.HEX)):
		page(key, f"function {path}/list_groups {{base:{base}}}", guard=others)
	page("coup", f"""
data modify storage {ns}:competitive temp.entries set from storage {ns}:competitive entries
scoreboard players set #rank {ns}.competitive {Trigger.COUP}
execute store result score #player_count {ns}.data if entity @a[tag=!detached]
function {path}/coup/list with storage {ns}:competitive temp.entries[0]""", columns=4)


def write_game_button() -> None:
	""" Write objects/add_game, which adds the button of the game $(index) of the vote. """
	ns: str = Mem.ctx.project_id
	store: str = f"storage {ns}:competitive"
	write_function(f"{ns}:competitive/objects/add_game", f"""
$data modify {store} temp.button set value {{label:"",width:200,action:{{type:"run_command",command:"{trigger_command("$(trigger)")}"}}}}
{as_macro(per_lang(f"data modify {store} temp.button.label set from storage {ns}:main selections[$(index)].display_name_LANG"))}
data modify {store} dialog.actions append from {store} temp.button
""")


def write_group_list() -> None:
	""" Write objects/list_groups, which adds a button per other group: the heads of its players, its name and, unless the ranking is hidden, its points. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/list_groups", f"$scoreboard players set #base {ns}.competitive $(base)\n" + "\n".join(
		f"execute if data {store} members[{{group:{group}}}] unless score @s {ns}.competitive.group matches {group} run function {path}/list_group {{group:{group}}}"
		for group in range(1, MAX_GROUPS + 1)
	))
	write_function(f"{path}/list_group", f"""
$data modify {store} temp.button set from {store} groups.$(group)
data modify {store} temp.button.heads set value []
data modify {store} temp.members set value []
$data modify {store} temp.members append from {store} members[{{group:$(group)}}]
function {path}/add_head with {store} temp.members[0]
$scoreboard players set #trigger {ns}.competitive $(group)
execute store result {store} temp.button.trigger int 1 run scoreboard players operation #trigger {ns}.competitive += #base {ns}.competitive

data modify {store} temp.button.points set value ""
$execute if score #hidden {ns}.competitive matches 0 store result {store} temp.total int 1 run scoreboard players get #group_$(group) {ns}.competitive.points
execute if score #hidden {ns}.competitive matches 0 run function {path}/add_total with {store} temp
{per_lang(f"data modify {store} temp.button.name set from {store} temp.button.LANG")}
function {path}/add_group_button with {store} temp.button
""")
	write_function(f"{path}/add_head", f"""
$data modify {store} temp.button.heads append value {HEAD}
data remove {store} temp.members[0]
execute if data {store} temp.members[0] run function {path}/add_head with {store} temp.members[0]
""")
	write_function(f"{path}/add_total", f'$data modify {store} temp.button.points set value "  $(total) pts"')
	label: str = f'["",$(heads),{{text:" ■ ",color:"$(color)"}},"$(name)",{{text:"$(points)",color:"{QUIET}"}}]'
	write_function(f"{path}/add_group_button", f'$data modify {store} dialog.actions append value {{label:{label},width:200,action:{{type:"run_command",command:"{trigger_command("$(trigger)")}"}}}}')

