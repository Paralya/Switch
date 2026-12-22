""" What the menu tells the host about the limits of a session: room for the players present, games they can play, and when a setting applies. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from .definitions import MAX_GROUPS, NO_LIMIT, SETTINGS
from .session import QUARTER_MULTIPLIERS
from .texts import message, per_lang
from .topaz import GAME_GAIN, GIFT_PART, SUPPORT_GAIN

# Constants
COUNTS: tuple[str, ...] = ("present", "places", "enabled", "playable", "needed")
""" Scores #<name> {ns}.competitive that config/count fills, and names of $(<name>) in the notes. """

LARGEST_GROUP: int = max(next(setting.values for setting in SETTINGS if setting.key == "size"))

SETTINGS_NOTES: dict[str, tuple[str, ...]] = {
	"fr": (
		"Durée : un jeu lancé avant la fin se termine normalement. Le classement est caché la dernière heure, ou le dernier tiers d'une session de moins de 3 h.",
		f"Points : {', '.join(f'x{percent / 100:g}'.replace('.', ',') for percent in QUARTER_MULTIPLIERS)}, un palier par quart de la durée.",
		"Vote : il ferme 5 s après le dernier votant, sans reproposer le dernier jeu.",
		f"Topaz : {GAME_GAIN} par partie et par groupe, {GAME_GAIN + SUPPORT_GAIN} pour le dernier tiers du classement. Un groupe en donne au plus {100 // GIFT_PART} % entre deux parties, et plus du tout quand le classement est caché.",
		f"{MAX_GROUPS} groupes au maximum : {MAX_GROUPS} joueurs en solo, {2 * MAX_GROUPS} en duo, {LARGEST_GROUP * MAX_GROUPS} par {LARGEST_GROUP}.",
	),
	"en": (
		"Duration: a game launched before the end is played to its end. The ranking is hidden for the last hour, or the last third of a session under 3 h.",
		f"Points: {', '.join(f'x{percent / 100:g}' for percent in QUARTER_MULTIPLIERS)}, one step per quarter of the duration.",
		"Vote: it closes 5 s after the last voter, without the last game played.",
		f"Topaz: {GAME_GAIN} per game and per group, {GAME_GAIN + SUPPORT_GAIN} for the last third of the ranking. A group gives at most {100 // GIFT_PART}% of them between two games, and none once the ranking is hidden.",
		f"{MAX_GROUPS} groups at most: {MAX_GROUPS} players alone, {2 * MAX_GROUPS} in pairs, {LARGEST_GROUP * MAX_GROUPS} by {LARGEST_GROUP}.",
	),
}


# Functions
def write_limits() -> None:
	""" Write config/count, then the notes that competitive/dialog/note/<name> adds under the text of a dialog. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/config"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/count", f"""
# Opening the session attaches the host reading the menu
function {path}/read
execute store result score #present {ns}.competitive if entity @a[tag=!detached]
execute if score #state {ns}.competitive matches 0 if entity @s[tag=detached] run scoreboard players add #present {ns}.competitive 1
scoreboard players operation #places {ns}.competitive = #size {ns}.competitive
scoreboard players operation #places {ns}.competitive *= #{MAX_GROUPS} {ns}.data

# A full vote holds the options and the random game, drawn without the last game played
scoreboard players operation #needed {ns}.competitive = #options {ns}.competitive
scoreboard players add #needed {ns}.competitive 2

scoreboard players set #enabled {ns}.competitive 0
scoreboard players set #playable {ns}.competitive 0
data modify {store} temp.entries set from {store} entries
function {path}/count_entry with {store} temp.entries[0]
{chr(10).join(f"execute store result {store} temp.counts.{name} int 1 run scoreboard players get #{name} {ns}.competitive" for name in COUNTS)}
""")
	write_function(f"{path}/count_entry", f"""
$execute unless data {store} config.off.$(key) run scoreboard players add #enabled {ns}.competitive 1
$execute unless data {store} config.off.$(key) if score #present {ns}.competitive matches $(min_players)..$(max_players) run scoreboard players add #playable {ns}.competitive 1
data remove {store} temp.entries[0]
execute if data {store} temp.entries[0] run function {path}/count_entry with {store} temp.entries[0]
""")

	present, places, playable, needed = (f"#{name} {ns}.competitive" for name in ("present", "places", "playable", "needed"))
	write_note("players", "\n".join((
		note(
			f"if score {present} <= {places}", "gray",
			fr=f"Joueurs présents : $(present), pour $(places) places ({MAX_GROUPS} groupes au maximum).",
			en=f"Players here: $(present), for $(places) places ({MAX_GROUPS} groups at most).",
		),
		note(
			f"if score {present} > {places}", "red",
			fr="Joueurs présents : $(present), pour $(places) places. Ceux en trop joueront sans groupe ni points : augmentez la taille des groupes.",
			en="Players here: $(present), for $(places) places. The others will play without a group or points: raise the group size.",
		),
	)))
	write_note("games", "\n".join((
		note(
			f"if score {playable} >= {needed}", "gray",
			fr="Jeux activés : $(enabled). Jouables avec les présents ($(present)) : $(playable).",
			en="Games switched on: $(enabled). Playable by those here ($(present)): $(playable).",
		),
		note(
			f"if score {playable} < {needed} unless score {playable} matches 0", "yellow",
			fr="Jeux activés : $(enabled). Jouables avec les présents ($(present)) : $(playable), il en faut $(needed) pour remplir chaque vote.",
			en="Games switched on: $(enabled). Playable by those here ($(present)): $(playable), a full vote takes $(needed).",
		),
		note(
			f"if score {playable} matches 0 unless score {present} matches 0", "red",
			fr="Aucun jeu activé ne se joue à $(present) : le vote serait vide.",
			en="No game switched on can be played by $(present): the vote would be empty.",
		),
		note(f"if score {present} matches 0", "gray", fr="Jeux activés : $(enabled).", en="Games switched on: $(enabled)."),
	)))


def write_note(name: str, content: str) -> None:
	""" Write competitive/dialog/note/<name>, whose texts name the counts as $(value). """
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:competitive/dialog/note/{name}", content)


def note(condition: str, color: str, **texts: str) -> str:
	""" Macro lines adding a paragraph to the dialog about to show, in the language of the player. """
	command: str = f"execute {condition} run data modify storage {Mem.ctx.project_id}:competitive dialog.body append value TEXT"
	lines: str = per_lang(command, **{lang: message({"text": text, "color": color}) for lang, text in texts.items()})
	return "\n".join(f"${line}" for line in lines.splitlines())


def show_notes(*names: str) -> str:
	""" Commands that count, then add these notes, for the `fill` of a dialog. """
	ns: str = Mem.ctx.project_id
	return "\n".join((
		f"function {ns}:competitive/config/count",
		*(f"function {ns}:competitive/dialog/note/{name} with storage {ns}:competitive temp.counts" for name in names),
	))


def entry_limits(entry: JsonDict, lang: str) -> str:
	""" Players a game accepts and its number of maps.

	>>> entry_limits({"min_players": 2, "max_players": 16, "maps": [{}, {}]}, "fr")
	'2 à 16 joueurs, 2 maps'
	>>> entry_limits({"min_players": 1, "max_players": NO_LIMIT, "maps": [{}]}, "en")
	'1 player or more, 1 map'
	"""
	least, most, maps = entry["min_players"], entry["max_players"], len(entry["maps"])
	word: str = {"fr": "joueur", "en": "player"}[lang] + ("s" if most != NO_LIMIT or least > 1 else "")
	players: str = {
		"fr": f"{least} {word} ou plus" if most == NO_LIMIT else f"{least} à {most} {word}",
		"en": f"{least} {word} or more" if most == NO_LIMIT else f"{least} to {most} {word}",
	}[lang]
	return f"{players}, {maps} map{'s' if maps > 1 else ''}" if maps else players

