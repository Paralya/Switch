""" The saved profiles of the host: named copies {name, config} of the configuration, in storage {ns}:competitive profiles. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from .definitions import BANNED_BY_DEFAULT, MAX_PROFILES, OFF_BY_DEFAULT, SETTINGS, Trigger
from .texts import LIGHT_RED, as_macro, button, dialog, dumps, per_lang, tell, write_dialog

# Constants
NAME_LENGTH: int = 24


# Functions
def write_profiles() -> None:
	write_list()
	write_saving()
	write_loading()
	write_deletion()


def write_list() -> None:
	""" Write the list of the profiles, with a name to type for a new one.

	Saving is the one button that runs a function, since a name does not fit in a trigger: the game asks the operator to confirm it.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/dialog/profiles"
	store: str = f"storage {ns}:competitive"

	def profiles_dialog(lang: str) -> JsonDict:
		save: JsonDict = button({"text": {"fr": "Enregistrer sous ce nom", "en": "Save under this name"}[lang], "color": "green"}, 0)
		save["action"] = {"type": "dynamic/run_command", "template": f'/function {ns}:competitive/config/save_profile {{name:"$(name)"}}'}
		title, body, label = {
			"fr": (
				"Profils",
				f"Un profil garde les réglages, les jeux et les maps, pas les groupes ni les points. En charger un remplace la configuration actuelle. {MAX_PROFILES} profils au maximum.",
				f"Nom ({NAME_LENGTH} caractères, sans guillemets)",
			),
			"en": (
				"Profiles",
				f"A profile keeps the settings, the games and the maps, not the groups or the points. Loading one replaces the current configuration. {MAX_PROFILES} profiles at most.",
				f"Name ({NAME_LENGTH} characters, no quotes)",
			),
		}[lang]
		default: JsonDict = button({"fr": "Réglages d'origine", "en": "Default settings"}[lang], Trigger.LOAD_PROFILE + MAX_PROFILES)
		return dialog(title, [body], [save, default], 2, button({"fr": "Retour", "en": "Back"}[lang], Trigger.HOME)) | {
			"inputs": [{"type": "minecraft:text", "key": "name", "label": label, "max_length": NAME_LENGTH}],
		}

	write_dialog("profiles", fr=profiles_dialog("fr"), en=profiles_dialog("en"), fill=f"""
data modify {store} temp.profiles set from {store} profiles
scoreboard players set #item {ns}.competitive {Trigger.LOAD_PROFILE}
execute if data {store} temp.profiles[0] run function {path}/add with {store} temp.profiles[0]""")
	write_function(f"{path}/add", f"""
$data modify {store} temp.button set value {{name:"$(name)"}}
execute store result {store} temp.button.load int 1 run scoreboard players get #item {ns}.competitive
execute store result {store} temp.button.delete int 1 run scoreboard players add #item {ns}.competitive {Trigger.DELETE_PROFILE - Trigger.LOAD_PROFILE}
scoreboard players remove #item {ns}.competitive {Trigger.DELETE_PROFILE - Trigger.LOAD_PROFILE - 1}
function {path}/add_buttons with {store} temp.button

data remove {store} temp.profiles[0]
execute if data {store} temp.profiles[0] run function {path}/add with {store} temp.profiles[0]
""")
	load_button: JsonDict = button({"text": "$(name)", "color": "aqua"}, "$(load)")
	delete_buttons: dict[str, JsonDict] = {lang: button({"text": verb, "color": LIGHT_RED}, "$(delete)") for lang, verb in (("fr", "Supprimer"), ("en", "Delete"))}
	write_function(f"{path}/add_buttons", f"""
$data modify {store} dialog.actions append value {dumps(load_button)}
{as_macro(per_lang(f"data modify {store} dialog.actions append value TEXT", **delete_buttons))}
""")


def write_question(name: str, fr: tuple[str, str, str], en: tuple[str, str, str]) -> None:
	""" Write a dialog asking to confirm what happens to the profile temp.name, whose button sets the trigger to temp.trigger.

	Args:
		fr: Title, question and label of the button.
	"""
	french, english = (
		dialog(title, [question], [button({"text": label, "color": LIGHT_RED}, "$(trigger)")], 1, button(back, Trigger.PROFILES))
		for (title, question, label), back in ((fr, "Annuler"), (en, "Cancel"))
	)
	write_dialog(name, fr=french, en=english, source="temp")


def write_saving() -> None:
	""" Write save_profile, which asks before it replaces a profile of the same name. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/config"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/save_profile", f"""
$data modify {store} temp.name set value "$(name)"
execute if data {store} temp{{name:""}} run return run function {ns}:competitive/dialog/profiles/main
$execute if data {store} profiles[{{name:"$(name)"}}] run return run function {path}/ask_overwrite

execute store result score #item {ns}.competitive if data {store} profiles[]
execute if score #item {ns}.competitive matches {MAX_PROFILES}.. run return run function {path}/refuse_profile
$data modify {store} profiles append value {{name:"$(name)"}}
data modify {store} profiles[-1].config set from {store} config
function {ns}:competitive/dialog/profiles/main
""")
	write_function(f"{path}/refuse_profile", f"""
dialog clear @s
{tell("@s", [f"Il y a déjà {MAX_PROFILES} profils : supprimez-en un d'abord."], [f"There are already {MAX_PROFILES} profiles: delete one first."])}
""")

	write_question(
		"overwrite",
		fr=("Remplacer le profil", "Le profil $(name) existe déjà. Son contenu sera remplacé par la configuration actuelle.", "Remplacer"),
		en=("Replace the profile", "The profile $(name) already exists. The current configuration will replace its content.", "Replace"),
	)
	write_function(f"{path}/ask_overwrite", f"""
data modify {store} temp.profiles set from {store} profiles
scoreboard players set #item {ns}.competitive {Trigger.OVERWRITE_PROFILE}
function {path}/find_profile with {store} temp
execute store result {store} temp.trigger int 1 run scoreboard players get #item {ns}.competitive
function {ns}:competitive/dialog/overwrite/main
""")
	write_function(f"{path}/find_profile", f"""
data modify {store} temp.profile set from {store} temp.profiles[0]
$execute if data {store} temp.profile{{name:"$(name)"}} run return 0
scoreboard players add #item {ns}.competitive 1
data remove {store} temp.profiles[0]
function {path}/find_profile with {store} temp
""")
	write_function(f"{path}/overwrite_profile", f"""
scoreboard players remove #value {ns}.competitive {Trigger.OVERWRITE_PROFILE}
execute store result {store} temp.rank int 1 run scoreboard players get #value {ns}.competitive
function {path}/overwrite_rank with {store} temp
function {ns}:competitive/dialog/profiles/main
""")
	write_function(f"{path}/overwrite_rank", f"$execute if data {store} profiles[$(rank)] run data modify {store} profiles[$(rank)].config set from {store} config")


def write_loading() -> None:
	""" Write load_profile, and default, the configuration of a new world. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/config"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/load_profile", f"""
scoreboard players remove #value {ns}.competitive {Trigger.LOAD_PROFILE}
execute store result {store} temp.rank int 1 run scoreboard players get #value {ns}.competitive
execute if score #value {ns}.competitive matches {MAX_PROFILES} run function {path}/default
execute unless score #value {ns}.competitive matches {MAX_PROFILES} run function {path}/load_rank with {store} temp
function {path}/read
function {ns}:competitive/dialog/home/main
""")
	write_function(f"{path}/load_rank", f"$data modify {store} config set from {store} profiles[$(rank)].config")

	default: JsonDict = {
		"settings": {setting.key: setting.default for setting in SETTINGS},
		"off": dict.fromkeys(OFF_BY_DEFAULT, 1),
		"banned": {pool: dict.fromkeys(maps, 1) for pool, maps in BANNED_BY_DEFAULT.items()},
	}
	write_function(f"{path}/default", f"data modify {store} config set value {dumps(default)}")


def write_deletion() -> None:
	""" Write ask_delete and delete_profile, on each side of the question. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/config"
	store: str = f"storage {ns}:competitive"
	write_question(
		"delete",
		fr=("Supprimer le profil", "Le profil $(name) sera perdu.", "Supprimer"),
		en=("Delete the profile", "The profile $(name) will be lost.", "Delete"),
	)
	write_function(f"{path}/ask_delete", f"""
execute store result {store} temp.trigger int 1 run scoreboard players add #value {ns}.competitive {Trigger.CONFIRM_DELETE - Trigger.DELETE_PROFILE}
execute store result {store} temp.rank int 1 run scoreboard players remove #value {ns}.competitive {Trigger.CONFIRM_DELETE}
function {path}/read_profile_name with {store} temp
function {ns}:competitive/dialog/delete/main
""")
	write_function(f"{path}/read_profile_name", f"$data modify {store} temp.name set from {store} profiles[$(rank)].name")
	write_function(f"{path}/delete_profile", f"""
scoreboard players remove #value {ns}.competitive {Trigger.CONFIRM_DELETE}
execute store result {store} temp.rank int 1 run scoreboard players get #value {ns}.competitive
function {path}/delete_rank with {store} temp
function {ns}:competitive/dialog/profiles/main
""")
	write_function(f"{path}/delete_rank", f"$data remove {store} profiles[$(rank)]")

