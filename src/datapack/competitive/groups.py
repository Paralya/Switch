""" The groups of a session: who is in which, and how the last players are drawn into one.

A member is a row {name, id, group} of storage {ns}:competitive members, and {ns}.competitive.group holds their group, kept while they are offline.
When every group has one player, it goes by their name and head.
"""
# Imports
from stewbeet import Mem, write_function

from .definitions import MAX_GROUPS
from .group_pages import write_launch_dialog, write_players_dialog
from .objects.definitions import OBJECT_SCORES
from .texts import HEAD, LANGS, tell

# Constants
GROUP_SCORES: tuple[str, ...] = ("points", "topaz", "bought", "gift", "won", "taken", "converted", "lost", *OBJECT_SCORES)
""" Scores {ns}.competitive.<name> of #group_<number>. `gift` is the Topaz it can still give, and `bought` how many points came from Topaz.

Of its points, `won` come from games, `taken` from other groups and `converted` from the Topaz left at the end. `lost` are the ones it had and lost.
"""


# Functions
def write_groups() -> None:
	write_membership()
	write_draw()
	write_player_names()
	write_launch_dialog()
	write_players_dialog()


def write_membership() -> None:
	""" Write the ways into and out of a group, and the two ways to find one. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/group"
	store: str = f"storage {ns}:competitive"

	write_function(f"{ns}:competitive/name", f"""
# As a player: storage temp.name
function {ns}:utils/read_profile
data modify {store} temp.name set from storage {ns}:temp profile.name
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
scoreboard players set #crowd_changed {ns}.competitive 1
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
{tell(f"@a[tag=!detached,predicate={ns}:competitive/same_group]", [{"selector": "@s", "color": "yellow"}, " quitte votre groupe"], [{"selector": "@s", "color": "yellow"}, " leaves your group"])}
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
scoreboard players set #crowd_changed {ns}.competitive 1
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

	# /group/trim (the host may have lowered the size once groups were formed: the last players to enter leave those too big)
	write_function(f"{path}/trim", "\n".join(f"function {path}/trim_group {{group:{group}}}" for group in range(1, MAX_GROUPS + 1)))
	write_function(f"{path}/trim_group", f"""
data modify {store} temp.members set value []
$data modify {store} temp.members append from {store} members[{{group:$(group)}}]
execute store result score #members {ns}.competitive if data {store} temp.members[]
execute unless score #members {ns}.competitive > #size {ns}.competitive run return 0
function {path}/remove_member with {store} temp.members[-1]
$function {path}/trim_group {{group:$(group)}}
""")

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
execute if score #lone {ns}.competitive matches 1.. as @a[tag={ns}.competitive.drawn] run function {path}/join_lone
tag @a remove {ns}.competitive.drawn
function {path}/name_after_players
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
execute unless score #lone {ns}.competitive matches 1.. run return 0
function {path}/count_mine
execute unless score #members {ns}.competitive matches 3.. run return fail
function {path}/leave
scoreboard players operation #group {ns}.competitive = #lone {ns}.competitive
scoreboard players set #lone {ns}.competitive 0
function {path}/join
""")


def write_player_names() -> None:
	""" Write group/name_after_players, which names the groups after their only player in a session of groups of one. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/group"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/name_after_players", f"""
execute unless score #size {ns}.competitive matches 1 run return 0
data modify {store} temp.left set from {store} members
execute if data {store} temp.left[0] run function {path}/name_next with {store} temp.left[0]
""")
	write_function(f"{path}/name_next", f"""
$data modify {store} temp.named set from {store} groups.$(group)
$data modify {store} temp.named merge value {{name:"$(name)",group:$(group)}}
function {path}/name_after with {store} temp.named
data remove {store} temp.left[0]
execute if data {store} temp.left[0] run function {path}/name_next with {store} temp.left[0]
""")
	label: str = f'["",{HEAD},{{text:" $(name)",color:"$(color)",bold:true}}]'
	write_function(f"{path}/name_after", "\n".join(
		f'$data modify {store} groups.$(group) merge value {{{lang}:"$(name)",label_{lang}:{label}}}' for lang in LANGS
	))

