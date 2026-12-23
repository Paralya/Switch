""" What the host reads about the groups: the players without one before the launch, and the page that removes or adds a player. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from .definitions import MAX_GROUPS, Trigger
from .texts import HEAD, LIGHT_RED, QUIET, as_macro, button, dialog, per_lang, tell, trigger_command, write_dialog

# Constants
LIMITS: dict[str, str] = {
	"fr": f"{MAX_GROUPS} groupes au maximum. Un joueur déconnecté garde ses points, un groupe vidé perd les siens.",
	"en": f"{MAX_GROUPS} groups at most. A disconnected player keeps their points, an emptied group loses its own.",
}
""" What the page of the host tells about the groups. """


# Functions
def write_launch_dialog() -> None:
	""" Write group/name_undecided, which adds the player running it to storage temp.names, and the dialog that shows them before the launch. """
	ns: str = Mem.ctx.project_id
	store: str = f"storage {ns}:competitive"
	write_function(f"{ns}:competitive/group/name_undecided", f"""
function {ns}:competitive/name
function {ns}:competitive/group/add_undecided with {store} temp
""")
	# A space that never breaks the line keeps a head beside its name
	write_function(f"{ns}:competitive/group/add_undecided", f'$data modify {store} temp.names append value ["",{HEAD},{{text:"\\u00a0$(name)   ",color:"yellow"}}]')

	texts: dict[str, tuple[str, str, str, str, str]] = {
		"fr": ("Lancer la session", "Ces joueurs n'ont pas de groupe :", "Le lancement leur en donne un au hasard.", "Lancer quand même", "Attendre"),
		"en": ("Launch the session", "These players have no group:", "The launch gives them one at random.", "Launch anyway", "Wait"),
	}
	dialogs: dict[str, JsonDict] = {
		lang: dialog(title, [{"text": without, "color": "gold"}, [""], {"text": drawn, "color": QUIET}], [button({"text": launch, "color": "green"}, Trigger.FORCE_LAUNCH)], 1, button(wait, Trigger.HOME))
		for lang, (title, without, drawn, launch, wait) in texts.items()
	}
	write_dialog("launch", dialogs["fr"], dialogs["en"], fill=f"data modify {store} dialog.body[1].contents append from {store} temp.names[]")


def write_players_dialog() -> None:
	""" Write the page where the host removes a member, or adds a player who came after the launch. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/dialog/players"
	store: str = f"storage {ns}:competitive"
	refresh: dict[str, JsonDict] = {lang: button({"text": label, "color": QUIET}, Trigger.PLAYERS) for lang, label in (("fr", "Actualiser"), ("en", "Refresh"))}
	back: dict[str, JsonDict] = {lang: button(label, Trigger.HOME) for lang, label in (("fr", "Retour"), ("en", "Back"))}
	write_dialog(
		"players",
		fr=dialog("Joueurs et groupes", ["En rouge : retirer ce joueur de la session. En vert : l'ajouter, dans un groupe incomplet s'il y en a un.", LIMITS["fr"]], [refresh["fr"]], 2, back["fr"]),
		en=dialog("Players and groups", ["Red: remove this player from the session. Green: add them, to an incomplete group if there is one.", LIMITS["en"]], [refresh["en"]], 2, back["en"]),
		fill=f"""
scoreboard players set #excluded {ns}.competitive 0
function {path}/list {{color:"{LIGHT_RED}",base:{Trigger.REMOVE}}}
execute if score #state {ns}.competitive matches 2 as @a[scores={{{ns}.lang=0..}},team=!{ns}.tutorial] unless score @s {ns}.competitive.group matches 1.. run function {path}/add_newcomer""",
	)
	label: str = f'[{HEAD},{{text:" $(name) ",color:"$(color)"}},{{text:"$(detail)",color:"{QUIET}"}}]'
	write_function(f"{path}/add_button", f'$data modify {store} dialog.actions append value {{label:{label},action:{{type:"run_command",command:"{trigger_command("$(trigger)")}"}}}}')
	write_function(f"{path}/list_others", f"""
# For @s: a button per member of the other groups
scoreboard players operation #excluded {ns}.competitive = @s {ns}.competitive.group
$function {path}/list {{color:"$(color)",base:$(base)}}
""")
	write_function(f"{path}/count_others", f"""
execute store result score #others {ns}.competitive if data {store} members[]
function {ns}:competitive/group/count_mine
scoreboard players operation #others {ns}.competitive -= #members {ns}.competitive
""")
	write_function(f"{path}/list", f"""
$scoreboard players set #base {ns}.competitive $(base)
$data modify {store} temp.color set value "$(color)"
data modify {store} temp.members set from {store} members
execute if data {store} temp.members[0] run function {path}/next_member with {store} temp.members[0]
""")
	write_function(f"{path}/next_member", f"""
$execute unless score #excluded {ns}.competitive matches $(group) run function {path}/add_member with {store} temp.members[0]
data remove {store} temp.members[0]
execute if data {store} temp.members[0] run function {path}/next_member with {store} temp.members[0]
""")
	detail: str = per_lang(f"execute if score #size {ns}.competitive matches 2.. run data modify {store} temp.button.detail set from {store} groups.$(group).LANG")
	write_function(f"{path}/add_member", f"""
$data modify {store} temp.button set value {{name:"$(name)",detail:""}}
data modify {store} temp.button.color set from {store} temp.color
{as_macro(detail)}
$scoreboard players set #trigger {ns}.competitive $(id)
execute store result {store} temp.button.trigger int 1 run scoreboard players operation #trigger {ns}.competitive += #base {ns}.competitive
function {path}/add_button with {store} temp.button
""")
	write_function(f"{path}/add_newcomer", f"""
function {ns}:competitive/name
data modify {store} temp.button set value {{color:"green",detail:""}}
data modify {store} temp.button.name set from {store} temp.name
scoreboard players operation #trigger {ns}.competitive = @s {ns}.id
execute store result {store} temp.button.trigger int 1 run scoreboard players add #trigger {ns}.competitive {Trigger.ADD}
function {path}/add_button with {store} temp.button
""")

	write_function(f"{ns}:competitive/group/remove_by_host", f"""
scoreboard players remove #value {ns}.competitive {Trigger.REMOVE}
execute store result {store} temp.id int 1 run scoreboard players get #value {ns}.competitive
function {ns}:competitive/group/remove_member with {store} temp
function {ns}:competitive/banners/refresh
execute if score #state {ns}.competitive matches 2 as @a[tag=!detached] if score @s {ns}.id = #value {ns}.competitive run function {ns}:player/trigger/detach/main
execute if score #state {ns}.competitive matches 2 if score #engine_state {ns}.data matches 2 run function {ns}:competitive/board/build
function {path}/main
""")
	write_function(f"{ns}:competitive/group/add_by_host", f"""
scoreboard players remove #value {ns}.competitive {Trigger.ADD}
execute as @a if score @s {ns}.id = #value {ns}.competitive unless score @s {ns}.competitive.group matches 1.. run function {ns}:competitive/group/add_latecomer
scoreboard players set #group {ns}.competitive 1
execute as @a if score @s {ns}.id = #value {ns}.competitive unless score @s {ns}.competitive.group matches 1.. run scoreboard players set #group {ns}.competitive 0
execute if score #group {ns}.competitive matches 0 run return run function {ns}:competitive/group/refuse_latecomer
execute if score #state {ns}.competitive matches 2 if score #engine_state {ns}.data matches 2 run function {ns}:competitive/board/build
function {path}/main
""")

	write_function(f"{ns}:competitive/group/refuse_latecomer", f"""
dialog clear @s
{tell("@s", [f"Les {MAX_GROUPS} groupes sont complets\nCe joueur n'est pas ajouté"], [f"The {MAX_GROUPS} groups are full\nThis player is not added"])}
""")

	# During a game the latecomer waits for the next vote
	late: tuple[str, str] = ("Vous rejoignez la session au prochain vote !", "You join the session at the next vote!")
	write_function(f"{ns}:competitive/group/add_latecomer", f"""
function {ns}:competitive/group/draw
execute unless score @s {ns}.competitive.group matches 1.. run return fail
function {ns}:competitive/group/name_after_players
tag @s remove {ns}.competitive.spectator
execute unless score #engine_state {ns}.data matches 3 run return run function {ns}:player/trigger/attach/real_attach
tag @s add {ns}.competitive.waiting
{tell("@s", [late[0]], [late[1]])}
""")

