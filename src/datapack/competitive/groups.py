""" The groups of a session: who is in which, how the last players are drawn into one, and the page where the host edits them.

A member is a row {name, id, group} of storage {ns}:competitive members, and {ns}.competitive.group holds their group, kept while they are offline.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from .definitions import MAX_GROUPS, Trigger
from .texts import HEAD, LANGS, button, dialog, tell, trigger_command, write_dialog

# Constants
GROUP_SCORES: tuple[str, ...] = ("points", "topaz", "bought", "gift")
""" Scores {ns}.competitive.<name> of #group_<number>, `bought` being how many points came from Topaz and `gift` the Topaz it can still give. """

LIMITS: dict[str, str] = {
	"fr": f"{MAX_GROUPS} groupes au maximum. Un joueur déconnecté garde ses points, un groupe vidé perd les siens.",
	"en": f"{MAX_GROUPS} groups at most. A disconnected player keeps their points, an emptied group loses its own.",
}
""" What the page of the host tells about the groups. """


# Functions
def write_groups() -> None:
	write_membership()
	write_draw()
	write_players_dialog()


def write_membership() -> None:
	""" Write the ways into and out of a group, and the two ways to find one. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/group"
	store: str = f"storage {ns}:competitive"

	write_function(f"{ns}:competitive/name", f"""
# As a player: storage temp.name
execute in minecraft:overworld run setblock 0 13 0 air
execute in minecraft:overworld run setblock 0 13 0 yellow_shulker_box
execute in minecraft:overworld run loot insert 0 13 0 loot {ns}:get_username
execute in minecraft:overworld run data modify {store} temp.name set from block 0 13 0 Items[0].components."minecraft:profile".name
execute in minecraft:overworld run setblock 0 13 0 air
""")

	# /group/join (as a player: enters the group #group)
	write_function(f"{path}/join", f"""
scoreboard players operation @s {ns}.competitive.group = #group {ns}.competitive
scoreboard players add @s {ns}.competitive.points 0
function {ns}:competitive/name
execute store result {store} temp.id int 1 run scoreboard players get @s {ns}.id
execute store result {store} temp.group int 1 run scoreboard players get #group {ns}.competitive
function {path}/add_member with {store} temp
""")
	write_function(f"{path}/add_member", f"""
$data modify {store} members append value {{name:"$(name)",id:$(id),group:$(group)}}
$execute unless score #group_$(group) {ns}.competitive.points matches 0.. run function {path}/begin {{group:$(group)}}
""")

	write_function(f"{path}/begin", "\n".join(f"$scoreboard players set #group_$(group) {ns}.competitive.{name} 0" for name in GROUP_SCORES))

	# /group/move (as a player: leaves their group and their request for the group #group)
	write_function(f"{path}/move", f"""
scoreboard players reset @s {ns}.competitive.ask
scoreboard players reset @s {ns}.competitive.ask_ticks
execute if score @s {ns}.competitive.group matches 1.. run function {path}/leave_by_choice
function {path}/join
""")
	write_function(f"{path}/leave_by_choice", f"""
scoreboard players operation #kept {ns}.competitive = #group {ns}.competitive
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
function {path}/leave
{tell(f"@a[tag=!detached,predicate={ns}:competitive/same_group]", [{"selector": "@s", "color": "yellow"}, " quitte votre groupe."], [{"selector": "@s", "color": "yellow"}, " leaves your group."])}
scoreboard players operation #group {ns}.competitive = #kept {ns}.competitive
""")

	# /group/leave (as a player)
	write_function(f"{path}/leave", f"""
execute store result {store} temp.id int 1 run scoreboard players get @s {ns}.id
function {path}/remove_member with {store} temp
""")
	write_function(f"{path}/remove_member", f"""
$execute unless data {store} members[{{id:$(id)}}] run return fail
$data modify {store} temp merge from {store} members[{{id:$(id)}}]
$data remove {store} members[{{id:$(id)}}]
function {path}/forget with {store} temp
""")
	write_function(f"{path}/forget", f"""
$scoreboard players reset $(name) {ns}.competitive.group
$execute unless data {store} members[{{group:$(group)}}] run function {path}/end {{group:$(group)}}
$execute unless data {store} members[{{group:$(group)}}] run data remove {store} refusals[{{group:$(group)}}]
""")
	write_function(f"{path}/end", "\n".join(f"$scoreboard players reset #group_$(group) {ns}.competitive.{name}" for name in GROUP_SCORES))

	# /group/count (#members of the group #group)
	write_function(f"{path}/count", f"""
execute store result {store} temp.group int 1 run scoreboard players get #group {ns}.competitive
function {path}/count_macro with {store} temp
""")
	write_function(f"{path}/count_macro", f"$execute store result score #members {ns}.competitive if data {store} members[{{group:$(group)}}]")

	# /group/find_open and /group/find_empty (#group: the first group with room, or the first free number, 0 when there is none)
	write_function(f"{path}/find_open", f"scoreboard players set #group {ns}.competitive 0\n" + "\n".join(
		f"execute if score #group {ns}.competitive matches 0 store result score #members {ns}.competitive if data {store} members[{{group:{group}}}]\n"
		f"execute if score #group {ns}.competitive matches 0 if score #members {ns}.competitive matches 1.. if score #members {ns}.competitive < #size {ns}.competitive run scoreboard players set #group {ns}.competitive {group}"
		for group in range(1, MAX_GROUPS + 1)
	))
	write_function(f"{path}/find_empty", f"scoreboard players set #group {ns}.competitive 0\n" + "\n".join(
		f"execute if score #group {ns}.competitive matches 0 unless data {store} members[{{group:{group}}}] run scoreboard players set #group {ns}.competitive {group}"
		for group in range(1, MAX_GROUPS + 1)
	))


def write_draw() -> None:
	""" Write group/complete, which leaves no attached player without a group and, whenever the numbers allow it, none alone in theirs. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/group"
	write_function(f"{path}/complete", f"""
tag @a remove {ns}.competitive.drawn
execute as @a[tag=!detached,sort=random] unless score @s {ns}.competitive.group matches 1.. run function {path}/draw
execute if score #size {ns}.competitive matches 2.. as @a[tag=!detached,sort=random] run function {path}/draw_if_alone

# Groups of three or more: the last player drawn may be alone, and takes a player from another drawn group
scoreboard players set #lone {ns}.competitive 0
execute if score #size {ns}.competitive matches 3.. as @a[tag={ns}.competitive.drawn] run function {path}/find_lone
execute if score #lone {ns}.competitive matches 1.. as @a[tag={ns}.competitive.drawn] if score #lone {ns}.competitive matches 1.. run function {path}/join_lone
tag @a remove {ns}.competitive.drawn
""")
	write_function(f"{path}/count_mine", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
function {path}/count
""")
	write_function(f"{path}/draw_if_alone", f"""
function {path}/count_mine
execute unless score #members {ns}.competitive matches 1 run return 0
scoreboard players operation #kept {ns}.competitive = #group {ns}.competitive
function {path}/leave
function {path}/find_open
execute if score #group {ns}.competitive matches 0 run scoreboard players operation #group {ns}.competitive = #kept {ns}.competitive
tag @s add {ns}.competitive.drawn
function {path}/join
""")
	write_function(f"{path}/draw", f"""
function {path}/find_open
execute if score #group {ns}.competitive matches 0 run function {path}/find_empty
execute if score #group {ns}.competitive matches 0 run return fail
tag @s add {ns}.competitive.drawn
function {path}/join
""")
	write_function(f"{path}/find_lone", f"""
function {path}/count_mine
execute if score #members {ns}.competitive matches 1 run scoreboard players operation #lone {ns}.competitive = #group {ns}.competitive
""")
	write_function(f"{path}/join_lone", f"""
function {path}/count_mine
execute unless score #members {ns}.competitive matches 3.. run return fail
function {path}/leave
scoreboard players operation #group {ns}.competitive = #lone {ns}.competitive
scoreboard players set #lone {ns}.competitive 0
function {path}/join
""")


def write_players_dialog() -> None:
	""" Write the page where the host removes a member, or adds a player who came after the launch. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/dialog/players"
	store: str = f"storage {ns}:competitive"
	refresh: dict[str, JsonDict] = {lang: button({"text": label, "color": "gray"}, Trigger.PLAYERS) for lang, label in (("fr", "Actualiser"), ("en", "Refresh"))}
	back: dict[str, JsonDict] = {lang: button(label, Trigger.HOME) for lang, label in (("fr", "Retour"), ("en", "Back"))}
	write_dialog(
		"players",
		fr=dialog("Joueurs et groupes", ["En rouge : retirer ce joueur de la session. En vert : l'ajouter, dans un groupe incomplet s'il y en a un.", LIMITS["fr"]], [refresh["fr"]], 2, back["fr"]),
		en=dialog("Players and groups", ["Red: remove this player from the session. Green: add them, to an incomplete group if there is one.", LIMITS["en"]], [refresh["en"]], 2, back["en"]),
		fill=f"""
scoreboard players set #excluded {ns}.competitive 0
function {path}/list {{color:"red",base:{Trigger.REMOVE}}}
execute if score #state {ns}.competitive matches 2 as @a[scores={{{ns}.lang=0..}},team=!{ns}.tutorial] unless score @s {ns}.competitive.group matches 1.. run function {path}/add_newcomer""",
	)
	label: str = f'[{HEAD},{{text:" $(name) ",color:"$(color)"}},{{text:"$(detail)",color:"gray"}}]'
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
	write_function(f"{path}/add_member", f"""
$data modify {store} temp.button set value {{name:"$(name)"}}
data modify {store} temp.button.color set from {store} temp.color
{chr(10).join(f"$execute if score @s {ns}.lang matches {score} run data modify {store} temp.button.detail set from {store} groups.$(group).{lang}" for score, lang in enumerate(LANGS))}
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
{tell("@s", [f"Les {MAX_GROUPS} groupes sont complets : ce joueur n'est pas ajouté."], [f"The {MAX_GROUPS} groups are full: this player is not added."])}
""")

	# During a game the latecomer waits for the next vote
	late: tuple[str, str] = ("Vous rejoignez la session compétitive au prochain vote !", "You join the competitive session at the next vote!")
	write_function(f"{ns}:competitive/group/add_latecomer", f"""
function {ns}:competitive/group/draw
execute unless score @s {ns}.competitive.group matches 1.. run return fail
tag @s remove {ns}.competitive.spectator
execute unless score #engine_state {ns}.data matches 3 run return run function {ns}:player/trigger/attach/real_attach
tag @s add {ns}.competitive.waiting
{tell("@s", [late[0]], [late[1]])}
""")

