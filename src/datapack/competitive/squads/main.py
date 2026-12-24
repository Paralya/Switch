""" The groups as teams in the games for single players: #squads {ns}.competitive is 1 while such a game is played.

A function run as every player deals with a whole group at once, so its first line stops the members that are already dealt with.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..definitions import GROUPS
from ..texts import ATTACHED, as_macro, dumps, tell
from .absent import write_absence
from .definitions import ME, SQUAD_GAMES, TEAM_COLORS, WAITING
from .results import write_results
from .turns import write_turns

# Constants
BESIDE: tuple[tuple[int, int], ...] = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (-1, -1), (1, -1), (-1, 1))
""" Blocks around a player, x then z, where their teammates may stand. """


# Functions
def write_squads() -> None:
	write_begin()
	write_brief()
	write_teams()
	write_shared_scores()
	write_places()
	write_turns()
	write_absence()
	write_results()


def write_begin() -> None:
	""" Write squads/begin, run before the mode starts, squads/tick and squads/end. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads"
	game_is: str = f"execute if data storage {ns}:main {{current_game:"
	write_function(f"{path}/begin", f"""
scoreboard players set #squads {ns}.competitive 0
execute unless score #size {ns}.competitive matches 2.. run return 0
{chr(10).join(f'{game_is}"{game}"}} run return run function {path}/begin/{game}' for game in SQUAD_GAMES)}
""")
	for game, rules in SQUAD_GAMES.items():
		shared: str = rules.shared_score.format(ns=ns)

		# The strokes of a MiniGolf stay after it, and would be shared as a gain of the next one
		write_function(f"{path}/begin/{game}", f"""
scoreboard players set #squads {ns}.competitive 1
{f"function {path}/teams/create" if rules.fights else ""}
{f"scoreboard players set {ATTACHED} {ns}.competitive.shared 0" if shared else ""}
{f"scoreboard players reset {ATTACHED} {shared}" if shared else ""}
{f"function {path}/turns/begin" if rules.takes_turns else ""}
execute as {ATTACHED} run function {path}/brief {{fr:{dumps(rules.fr)},en:{dumps(rules.en)}}}
""")

	write_function(f"{path}/tick", "\n".join((
		*(
			f'{game_is}"{game}"}} run function {path}/share {{objective:"{rules.shared_score.format(ns=ns)}"}}'
			for game, rules in SQUAD_GAMES.items() if rules.shared_score
		),
		*(f'{game_is}"{game}"}} run function {path}/turns/tick' for game, rules in SQUAD_GAMES.items() if rules.takes_turns),
	)))
	write_function(f"{path}/end", f"scoreboard players set #squads {ns}.competitive 0\nfunction {path}/teams/remove\nfunction {path}/turns/end")


def write_brief() -> None:
	""" Write squads/brief {fr,en}, which tells a player who their teammates are and what changes. """
	ns: str = Mem.ctx.project_id
	mates: str = f"@a[tag=!detached,tag=!{ns}.{ME},predicate={ns}:competitive/same_group]"
	names: JsonDict = {"selector": mates, "color": "yellow"}
	told: str = tell("@s", ["Partie en groupe avec ", names, "\n$(fr)"], ["Group game with ", names, "\n$(en)"])
	alone: str = tell("@s", ["Partie en groupe, vous êtes seul dans le vôtre\n$(fr)"], ["Group game, you are alone in yours\n$(en)"])
	write_function(f"{ns}:competitive/squads/brief", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
tag @s add {ns}.{ME}
execute store success score #has_mates {ns}.competitive if entity {mates}
{as_macro(chr(10).join(
	f"execute if score #has_mates {ns}.competitive matches {has_mates} run {line}" for has_mates, lines in ((1, told), (0, alone)) for line in lines.splitlines()
))}
tag @s remove {ns}.{ME}
""")


def write_teams() -> None:
	""" Write teams/create and teams/remove, one team per group: teammates do not hurt each other and have names of the same color. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads/teams"
	group: str = f"scores={{{ns}.competitive.group="
	write_function(f"{path}/create", "\n".join(
		f'execute if entity @a[tag=!detached,{group}{number}}}] run function {path}/add {{group:{number},color:"{TEAM_COLORS[banner.color]}"}}'
		for number, banner in enumerate(GROUPS, start=1)
	))
	write_function(f"{path}/add", f"""
$team add {ns}.squad.$(group)
$team modify {ns}.squad.$(group) color $(color)
$team modify {ns}.squad.$(group) friendlyFire false
$team join {ns}.squad.$(group) @a[tag=!detached,{group}$(group)}}]
""")
	write_function(f"{path}/remove", "\n".join(f"team remove {ns}.squad.{number}" for number in range(1, len(GROUPS) + 1)))


def write_shared_scores() -> None:
	""" Write squads/share {objective}, which gives what a player gains to their teammates too, so that all of them hold the total of the group.

	{ns}.competitive.shared is the total already given. It also writes squads/copy {objective}, which gives them the player's own score.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads"
	shared: str = f"{ns}.competitive.shared"
	ours: str = f"predicate={ns}:competitive/same_group]"
	write_function(f"{path}/share", f"""
$execute as {ATTACHED} unless score @s $(objective) = @s {shared} run function {path}/share_gain {{objective:"$(objective)"}}
""")
	write_function(f"{path}/share_gain", f"""
$scoreboard players operation #gain {ns}.competitive = @s $(objective)
scoreboard players operation #gain {ns}.competitive -= @s {shared}
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
scoreboard players operation @a[tag=!detached,{ours} {shared} += #gain {ns}.competitive
tag @s add {ns}.{ME}
$scoreboard players operation @a[tag=!detached,tag=!{ns}.{ME},{ours} $(objective) += #gain {ns}.competitive
tag @s remove {ns}.{ME}
""")
	write_function(f"{path}/copy", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
$scoreboard players operation @a[tag=!detached,{ours} $(objective) = @s $(objective)
""")


def write_places() -> None:
	""" Write squads/gather, which puts everyone beside their first teammate, and squads/pick_mate {from,tag}, which tags one teammate of the player. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads"
	waiting: str = f"{ns}.{WAITING}"
	ours: str = f"predicate={ns}:competitive/same_group"
	write_function(f"{path}/gather", f"""
tag {ATTACHED} add {waiting}
execute as @a[tag={waiting},sort=random] at @s run function {path}/gather_mates
""")
	write_function(f"{path}/gather_mates", f"""
execute unless entity @s[tag={waiting}] run return 0
tag @s remove {waiting}
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute as @a[tag={waiting},{ours}] run function {path}/stand_beside
""")
	write_function(f"{path}/stand_beside", f"""
tag @s remove {waiting}
{chr(10).join(
	f"execute positioned ~{dx} ~ ~{dz} if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~"
	for dx, dz in BESIDE
)}
tp @s ~ ~ ~
""")
	write_function(f"{path}/pick_mate", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
$tag @a[tag=$(from),{ours},sort=random,limit=1] add $(tag)
""")

