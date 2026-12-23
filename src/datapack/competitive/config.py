""" What the host tunes before a session: settings, games and maps.

Storage {ns}:competitive config holds {settings: {duration: 180, ...}, off: {<entry key>: 1b}, banned: {<pool>: {<map>: 1b}}}.
Everything absent from off and banned is offered, so a new game or map joins the saved profiles by itself.
"""
# Imports
from itertools import pairwise

from stewbeet import JsonDict, Mem, TextComponent, write_function

from .definitions import AUTO, OFF_BY_DEFAULT, SETTINGS, Setting, Trigger, clock_text, setting_text
from .limits import SETTING_TIPS, TOPAZ_RULE, entry_limits, facts, show_notes
from .texts import LANGS, LIGHT_RED, QUIET, button, dialog, dumps, message, per_lang, trigger_command, write_dialog
from .topaz import topaz_text

# Constants
SETUP: str = "0..1"
RUNNING: str = "2"
ANY_SESSION: str = "1.."

HOME_BUTTONS: tuple[tuple[str, Trigger, str, dict[str, str], dict[str, str]], ...] = (
	("0..", Trigger.SETTINGS, "aqua", {"fr": "Réglages", "en": "Settings"}, {"fr": "Durée, classement caché, vote, taille des groupes", "en": "Duration, hidden ranking, vote, group size"}),
	("0..", Trigger.GAMES, "aqua", {"fr": "Jeux", "en": "Games"}, {"fr": "Activer ou retirer des jeux du vote", "en": "Add games to the vote or remove them"}),
	("0..", Trigger.MAPS, "aqua", {"fr": "Maps", "en": "Maps"}, {"fr": "Choisir les maps de chaque jeu", "en": "Choose the maps of each game"}),
	(SETUP, Trigger.PROFILES, "aqua", {"fr": "Profils", "en": "Profiles"}, {"fr": "Garder ces réglages ou en reprendre d'autres", "en": "Keep these settings or load others"}),
	(RUNNING, Trigger.SHOP, "yellow", {"fr": "Boutique Topaz", "en": "Topaz shop"}, {"fr": "La boutique de votre groupe", "en": "The shop of your group"}),
	(ANY_SESSION, Trigger.PLAYERS, "yellow", {"fr": "Joueurs et groupes", "en": "Players and groups"}, {"fr": "Ajouter un retardataire ou retirer un joueur", "en": "Add a latecomer or remove a player"}),
	("0", Trigger.OPEN, "green", {"fr": "Ouvrir la session", "en": "Open the session"}, {"fr": "Arrête la partie en cours et emmène les joueurs sur la map", "en": "Stops the current game and takes the players to the map"}),
	("1", Trigger.LAUNCH, "green", {"fr": "Lancer la session", "en": "Launch the session"}, {"fr": "Démarre le chrono et le premier vote. Ensuite, un retardataire s'ajoute à la main", "en": "Starts the clock and the first vote. A latecomer is then added by hand"}),
	(RUNNING, Trigger.LAST_GAME, "yellow", {"fr": "Finir après cette partie", "en": "End after this game"}, {"fr": "Pendant un vote, le classement final s'affiche tout de suite", "en": "During a vote, the final ranking shows at once"}),
	(ANY_SESSION, Trigger.ASK_CLOSE, LIGHT_RED, {"fr": "Fermer la session", "en": "Close the session"}, {"fr": "Retour aux parties normales", "en": "Back to the normal games"}),
)
""" (session states showing it, trigger, color, label, tooltip) of each button of the main menu. """


# Functions
def write_config(entries: list[JsonDict]) -> None:
	""" Write the menu of the host and what its buttons change.

	Args:
		entries: What definitions.session_entries gives.
	"""
	write_home()
	write_settings()
	write_values()
	write_games(entries)
	write_maps(entries)


def back_button(target: Trigger, lang: str) -> JsonDict:
	return button({"fr": "Retour", "en": "Back"}[lang], target)


def write_home() -> None:
	""" Write the main menu, and the question that comes before closing a session. """
	ns: str = Mem.ctx.project_id
	summary: dict[str, list[TextComponent]] = {
		"fr": [
			facts(("Durée ", "$(duration)", "gold"), ("Classement caché ", "$(hide)", "gold")),
			facts(("Vote ", "$(vote)", "aqua"), ("Jeux proposés ", "$(options)", "aqua")),
			facts(("Joueurs par groupe ", "$(size)", "green")),
		],
		"en": [
			facts(("Duration ", "$(duration)", "gold"), ("Ranking hidden ", "$(hide)", "gold")),
			facts(("Vote ", "$(vote)", "aqua"), ("Games offered ", "$(options)", "aqua")),
			facts(("Players per group ", "$(size)", "green")),
		],
	}
	fill: str = "\n".join(
		f"execute if score @s {ns}.lang matches {score} if score #state {ns}.competitive matches {states} run data modify storage {ns}:competitive dialog.actions append value "
		+ dumps(button({**topaz_text(label[lang]), "color": color}, trigger, tooltip[lang]))
		for score, lang in enumerate(LANGS) for states, trigger, color, label, tooltip in HOME_BUTTONS
	)
	write_dialog(
		"home", fr=dialog("Session compétitive", [stacked(summary["fr"])], []), en=dialog("Competitive session", [stacked(summary["en"])], []),
		fill=f"{fill}\n{show_notes('players', 'games')}", source="temp.shown", before=f"function {ns}:competitive/config/describe",
	)

	write_dialog(
		"close",
		fr=dialog("Fermer la session", ["Les groupes et les points seront perdus."], [button({"text": "Fermer la session", "color": LIGHT_RED}, Trigger.CLOSE)], 1, back_button(Trigger.HOME, "fr")),
		en=dialog("Close the session", ["The groups and the points will be lost."], [button({"text": "Close the session", "color": LIGHT_RED}, Trigger.CLOSE)], 1, back_button(Trigger.HOME, "en")),
	)


def stacked(lines: list[TextComponent]) -> TextComponent:
	""" One paragraph of several lines. """
	return ["", *(part for rank, line in enumerate(lines) for part in (["\n", line] if rank else [line]))]


def write_settings() -> None:
	""" Write the settings dialog: a line per setting, its value between a button that lowers it and one that raises it. """
	ns: str = Mem.ctx.project_id

	def settings_dialog(lang: str) -> JsonDict:
		lower, higher, hover = {
			"fr": ("Baisser", "Augmenter", "Survolez un réglage pour lire ce qu'il change"),
			"en": ("Lower", "Raise", "Hover a setting to read what it changes"),
		}[lang]
		actions: list[JsonDict] = []
		for rank, setting in enumerate(SETTINGS):
			label: JsonDict = {"text": f"{setting.label[lang]}   ", "extra": [{"text": f"$({setting.key})", "color": "yellow"}]}
			actions += [
				button({"text": "-", "color": LIGHT_RED}, Trigger.LOWER_SETTING + rank, lower, 24),
				button(label, Trigger.RAISE_SETTING + rank, SETTING_TIPS[setting.key][lang], 230),
				button({"text": "+", "color": "green"}, Trigger.RAISE_SETTING + rank, higher, 24),
			]
		return dialog(
			{"fr": "Réglages", "en": "Settings"}[lang], [{**topaz_text(TOPAZ_RULE[lang]), "color": QUIET}, {"text": hover, "color": "aqua"}], actions, 3, back_button(Trigger.HOME, lang),
		)

	running: dict[str, JsonDict] = {
		"fr": message({"text": "Session en cours : effet au prochain vote, sans refaire les groupes", "color": "gold"}),
		"en": message({"text": "Session in progress: counts from the next vote, the groups stay as they are", "color": "gold"}),
	}
	write_dialog(
		"settings", fr=settings_dialog("fr"), en=settings_dialog("en"), source="temp.shown", before=f"function {ns}:competitive/config/describe",
		fill=per_lang(f"execute if score #state {ns}.competitive matches {RUNNING} run data modify storage {ns}:competitive dialog.body append value TEXT", **running),
	)


def write_values() -> None:
	""" Write config/lower_<key> and config/raise_<key>, config/read, which gives the settings to the scores, and config/describe, which writes them as text in storage temp.shown. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/config"
	config: str = f"storage {ns}:competitive config.settings"
	shown: str = f"storage {ns}:competitive temp.shown"
	for setting in SETTINGS:
		for name, values in (("lower", setting.values[::-1]), ("raise", setting.values)):
			write_function(f"{path}/{name}_{setting.key}", "\n".join(
				f"execute if data {config}{{{setting.key}:{number}}} run return run function {path}/set {{key:{setting.key},number:{other}}}" for number, other in pairwise(values)
			))
	write_function(f"{path}/set", f"""
$data modify {config}.$(key) set value $(number)
function {path}/read
execute if score #state {ns}.competitive matches 1 run function {ns}:competitive/banners/update
execute if score #state {ns}.competitive matches 1 as @a[tag=!detached] run function {ns}:competitive/banners/give
function {ns}:competitive/dialog/settings/main
""")

	# A profile saved before a setting existed does not hold it
	write_function(f"{path}/read", "\n".join(
		f"execute unless data {config}.{setting.key} run data modify {config}.{setting.key} set value {setting.default}\n"
		f"execute store result score #{setting.key} {ns}.competitive run data get {config}.{setting.key}" for setting in SETTINGS
	))

	def described(setting: Setting, number: int) -> str:
		texts: dict[str, str] = {lang: setting_text(setting, number, lang) for lang in LANGS}
		return per_lang(f"execute if data {config}{{{setting.key}:{number}}} run data modify {shown}.{setting.key} set value TEXT", **texts)

	durations: tuple[int, ...] = next(setting.values for setting in SETTINGS if setting.key == "duration")
	write_function(f"{path}/describe", "\n".join((
		f"function {path}/read",
		*(described(setting, number) for setting in SETTINGS for number in setting.values if number != AUTO),
		*(f'execute if data {config}{{duration:{number},hide:{AUTO}}} run data modify {shown}.hide set value "{clock_text(min(number // 3, 60))} (auto)"' for number in durations),
	)))


def entry_grid(entries: list[JsonDict], lang: str, trigger: Trigger, mark: bool) -> list[JsonDict]:
	""" One small button per game, four per line so that the whole catalogue fits on the screen.

	Args:
		mark: True for every game behind a check, which {ns}:competitive/dialog/games turns into a cross, False for the games with maps to choose.
	"""
	off: str = {"fr": "\nRetiré d'origine", "en": "\nRemoved by default"}[lang]
	return [
		button(
			["", *([{"text": "✅ ", "color": "green"}] if mark else []), {"text": entry[f"display_name_{lang}"]["text"]}], trigger + rank,
			entry_limits(entry, lang) + (off if entry["key"] in OFF_BY_DEFAULT else ""), width=122,
		)
		for rank, entry in enumerate(entries) if mark or entry["maps"]
	]


def write_games(entries: list[JsonDict]) -> None:
	""" Write the grid that switches each game on and off. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/config"
	store: str = f"storage {ns}:competitive"
	write_dialog(
		"games",
		fr=dialog("Jeux du vote", ["Un clic retire un jeu ou le remet. Au survol : joueurs acceptés et maps."], entry_grid(entries, "fr", Trigger.TOGGLE_GAME, mark=True), 4, back_button(Trigger.HOME, "fr")),
		en=dialog("Games of the vote", ["Click a game to remove it or put it back. Hover it for its players and maps."], entry_grid(entries, "en", Trigger.TOGGLE_GAME, mark=True), 4, back_button(Trigger.HOME, "en")),
		fill="\n".join(
			f'execute if data {store} config.off.{entry["key"]} run data modify {store} dialog.actions[{rank}].label[1] set value {{text:"✘ ",color:"{LIGHT_RED}"}}'
			for rank, entry in enumerate(entries)
		) + f"\n{show_notes('games')}",
	)
	write_function(f"{path}/toggle_game", f"""
scoreboard players remove #value {ns}.competitive {Trigger.TOGGLE_GAME}
execute store result {store} temp.rank int 1 run scoreboard players get #value {ns}.competitive
function {path}/read_entry with {store} temp
function {path}/toggle_key with {store} temp.entry
function {ns}:competitive/dialog/games/main
""")
	write_function(f"{path}/read_entry", f"$data modify {store} temp.entry set from {store} entries[$(rank)]")
	write_function(f"{path}/toggle_key", f'$function {path}/toggle {{path:"off.$(key)"}}')
	write_function(f"{path}/toggle", f"""
$execute if data {store} config.$(path) run return run data remove {store} config.$(path)
$data modify {store} config.$(path) set value 1b
""")


def write_maps(entries: list[JsonDict]) -> None:
	""" Write the grid of the games, then the maps of the one chosen, each switched on and off. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/config"
	store: str = f"storage {ns}:competitive"
	write_dialog(
		"maps",
		fr=dialog("Maps de chaque jeu", ["Choisissez un jeu pour voir ses maps. Une map jouée ne revient que lorsque toutes celles du jeu ont été vues."], entry_grid(entries, "fr", Trigger.GAME_MAPS, mark=False), 4, back_button(Trigger.HOME, "fr")),
		en=dialog("Maps of each game", ["Choose a game to see its maps. A map comes back only once all those of the game have been seen."], entry_grid(entries, "en", Trigger.GAME_MAPS, mark=False), 4, back_button(Trigger.HOME, "en")),
	)

	# Storage temp.rank is the entry shown, and #item walks its maps
	all_maps: dict[str, JsonDict] = {lang: button({"text": {"fr": "Tout remettre", "en": "Put them all back"}[lang], "color": "yellow"}, "$(reset)") for lang in LANGS}
	write_dialog(
		"game_maps",
		fr=dialog("Maps : $(label)", ["Un clic retire une map ou la remet. Si toutes sont retirées, elles comptent toutes."], [all_maps["fr"]], 3, back_button(Trigger.MAPS, "fr")),
		en=dialog("Maps: $(label)", ["Click a map to remove it or put it back. With all of them removed, they all count."], [all_maps["en"]], 3, back_button(Trigger.MAPS, "en")),
		fill=f"""
data modify {store} temp.maps set from {store} temp.entry.maps
scoreboard players set #item {ns}.competitive 0
execute if data {store} temp.maps[0] run function {ns}:competitive/dialog/game_maps/add with {store} temp.maps[0]""",
		source="temp",
	)
	write_function(f"{ns}:competitive/dialog/game_maps/add", f"""
execute store result {store} temp.button.trigger int 1 run scoreboard players add #base {ns}.competitive 1
$data modify {store} temp.button.label set value "$(label)"
data modify {store} temp.button.mark set value '{{text:"✅ ",color:"green"}}'
$execute if data {store} config.banned.$(pool).$(id) run data modify {store} temp.button.mark set value '{{text:"✘ ",color:"{LIGHT_RED}"}}'
function {ns}:competitive/dialog/game_maps/add_button with {store} temp.button

data remove {store} temp.maps[0]
execute if data {store} temp.maps[0] run function {ns}:competitive/dialog/game_maps/add with {store} temp.maps[0]
""")
	write_function(f"{ns}:competitive/dialog/game_maps/add_button", f'$data modify {store} dialog.actions append value {{label:["",$(mark),{{text:"$(label)"}}],width:150,action:{{type:"run_command",command:"{trigger_command("$(trigger)")}"}}}}')

	write_function(f"{path}/game_maps", f"""
scoreboard players remove #value {ns}.competitive {Trigger.GAME_MAPS}
function {path}/show_maps
""")
	write_function(f"{path}/show_maps", f"""
execute store result {store} temp.rank int 1 run scoreboard players get #value {ns}.competitive
function {path}/read_entry with {store} temp
data modify {store} temp.label set from {store} temp.entry.display_name_fr.text
execute if score @s {ns}.lang matches 1 run data modify {store} temp.label set from {store} temp.entry.display_name_en.text

# Map k of the entry answers to #base + k, from 1, and #base itself puts them all back
scoreboard players operation #base {ns}.competitive = #value {ns}.competitive
scoreboard players operation #base {ns}.competitive *= #1000 {ns}.data
execute store result {store} temp.reset int 1 run scoreboard players add #base {ns}.competitive {Trigger.TOGGLE_MAP}
function {ns}:competitive/dialog/game_maps/main
""")
	write_function(f"{path}/toggle_map", f"""
scoreboard players remove #value {ns}.competitive {Trigger.TOGGLE_MAP}
scoreboard players operation #item {ns}.competitive = #value {ns}.competitive
scoreboard players operation #item {ns}.competitive %= #1000 {ns}.data
scoreboard players operation #value {ns}.competitive /= #1000 {ns}.data

execute store result {store} temp.rank int 1 run scoreboard players get #value {ns}.competitive
function {path}/read_entry with {store} temp
execute if score #item {ns}.competitive matches 0 run function {path}/reset_pool with {store} temp.entry.maps[0]
execute store result {store} temp.rank int 1 run scoreboard players remove #item {ns}.competitive 1
execute if score #item {ns}.competitive matches 0.. run function {path}/read_map with {store} temp
execute if score #item {ns}.competitive matches 0.. run function {path}/toggle_pool with {store} temp.map
function {path}/show_maps
""")
	write_function(f"{path}/reset_pool", f"$data remove {store} config.banned.$(pool)")
	write_function(f"{path}/read_map", f"$data modify {store} temp.map set from {store} temp.entry.maps[$(rank)]")
	write_function(f"{path}/toggle_pool", f'$function {path}/toggle {{path:"banned.$(pool).$(id)"}}')

