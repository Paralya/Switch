""" What the menu tells the host about a session: what each setting does, the room for the players present, and the games they can play. """
# Imports
from stewbeet import JsonDict, Mem, TextComponent, write_function

from .definitions import MAX_GROUPS, NO_LIMIT, SETTINGS
from .session import QUARTER_MULTIPLIERS
from .texts import LIGHT_RED, QUIET, as_macro, message, per_lang
from .topaz import GAME_GAIN, SUPPORT_GAIN

# Constants
COUNTS: tuple[str, ...] = ("present", "places", "enabled", "playable", "needed")
""" Scores #<name> {ns}.competitive that config/count fills, and names of $(<name>) in the notes. """

PLAYABLE: dict[str, str] = {"fr": "Jouables avec les présents", "en": "Playable by those here"}

LARGEST_GROUP: int = max(next(setting.values for setting in SETTINGS if setting.key == "size"))
QUARTERS: str = ", ".join(f"x{percent / 100:g}" for percent in QUARTER_MULTIPLIERS)

SETTING_TIPS: dict[str, dict[str, str]] = {
	"duration": {
		"fr": f"Un jeu lancé avant la fin se termine normalement.\nLes points augmentent à chaque quart de la durée : {QUARTERS}.",
		"en": f"A game launched before the end is played to its end.\nThe points go up with each quarter of the duration: {QUARTERS}.",
	},
	"hide": {
		"fr": "Temps avant la fin où le classement disparaît du tableau. Les dons de Topaz s'arrêtent avec lui.\nAuto : la dernière heure, ou le dernier tiers d'une session de moins de 3h.",
		"en": "Time before the end when the ranking leaves the board. The gifts of Topaz stop with it.\nAuto: the last hour, or the last third of a session under 3h.",
	},
	"vote": {
		"fr": "Temps pour choisir le prochain jeu.\nLe vote ferme plus tôt, 5s après le dernier votant.",
		"en": "Time to choose the next game.\nThe vote closes earlier, 5s after the last voter.",
	},
	"options": {
		"fr": "Jeux tirés au sort à chaque vote, plus un jeu surprise.\nLe dernier jeu joué n'y est jamais.",
		"en": "Games drawn for each vote, plus a surprise one.\nThe last game played is never among them.",
	},
	"size": {
		"fr": f"{MAX_GROUPS} groupes au maximum : {MAX_GROUPS} joueurs en solo, {2 * MAX_GROUPS} en duo, {LARGEST_GROUP * MAX_GROUPS} par {LARGEST_GROUP}.\nLes groupes déjà formés restent comme ils sont.",
		"en": f"{MAX_GROUPS} groups at most: {MAX_GROUPS} players alone, {2 * MAX_GROUPS} in pairs, {LARGEST_GROUP * MAX_GROUPS} by {LARGEST_GROUP}.\nThe groups already formed stay as they are.",
	},
}
""" What is read when hovering each setting. """

TOPAZ_RULE: dict[str, str] = {
	"fr": f"Chaque partie rapporte {GAME_GAIN}$T à chaque groupe,\net {GAME_GAIN + SUPPORT_GAIN}$T à ceux du dernier tiers du classement",
	"en": f"Each game earns each group {GAME_GAIN}$T,\nand {GAME_GAIN + SUPPORT_GAIN}$T those in the last third of the ranking",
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
			f"if score {present} <= {places}",
			fr=facts(("Joueurs présents ", "$(present)", "yellow"), ("Places ", f"$(places) ({MAX_GROUPS} groupes)", "white")),
			en=facts(("Players here ", "$(present)", "yellow"), ("Places ", f"$(places) ({MAX_GROUPS} groups)", "white")),
		),
		note(
			f"if score {present} > {places}",
			fr={"text": "Joueurs présents : $(present), pour $(places) places. Ceux en trop joueront sans groupe ni points : augmentez la taille des groupes.", "color": LIGHT_RED},
			en={"text": "Players here: $(present), for $(places) places. The others will play without a group or points: raise the group size.", "color": LIGHT_RED},
		),
	)))
	enabled: dict[str, tuple[str, str, str]] = {"fr": ("Jeux activés ", "$(enabled)", "yellow"), "en": ("Games switched on ", "$(enabled)", "yellow")}
	write_note("games", "\n".join((
		note(
			f"if score {playable} >= {needed}",
			fr=facts(enabled["fr"], (f"{PLAYABLE['fr']} ", "$(playable)", "green")), en=facts(enabled["en"], (f"{PLAYABLE['en']} ", "$(playable)", "green")),
		),
		note(
			f"if score {playable} < {needed} unless score {playable} matches 0",
			fr=facts(enabled["fr"], (f"{PLAYABLE['fr']} ", "$(playable), il en faut $(needed) pour remplir chaque vote", "gold")),
			en=facts(enabled["en"], (f"{PLAYABLE['en']} ", "$(playable), a full vote takes $(needed)", "gold")),
		),
		note(
			f"if score {playable} matches 0 unless score {present} matches 0",
			fr={"text": "Aucun jeu activé ne se joue à $(present) : le vote serait vide", "color": LIGHT_RED},
			en={"text": "No game switched on can be played by $(present): the vote would be empty", "color": LIGHT_RED},
		),
		note(f"if score {present} matches 0", fr=facts(enabled["fr"]), en=facts(enabled["en"])),
	)))


def facts(*parts: tuple[str, str, str]) -> TextComponent:
	""" A line of (label, value, color of the value), the colors telling them apart. """
	return ["", *(part for rank, (label, shown, color) in enumerate(parts) for part in ({"text": "     " * bool(rank) + label, "color": QUIET}, {"text": shown, "color": color}))]


def write_note(name: str, content: str) -> None:
	""" Write competitive/dialog/note/<name>, whose texts name the counts as $(value). """
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:competitive/dialog/note/{name}", content)


def note(condition: str, **texts: TextComponent) -> str:
	""" Macro lines adding a paragraph to the dialog about to show, in the language of the player. """
	command: str = f"execute {condition} run data modify storage {Mem.ctx.project_id}:competitive dialog.body append value TEXT"
	return as_macro(per_lang(command, **{lang: message(text) for lang, text in texts.items()}))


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

