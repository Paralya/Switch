""" Teams that put the prestige badge before a name: in the lobby, and in the modes that leave the players without a team. """
# Imports
from stewbeet import Mem, write_function

from ..modes.emit import badge
from .definitions import LEVELS, RANKS


# Functions
def write_teams() -> None:
	""" Write the teams, and the functions that put a player in the one of their prestige. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/team"

	for rank in (0, *RANKS):
		team: str = lobby_team(rank)
		badges: str = ",".join([badge("lobby"), *([badge(f"prestige_{rank}")] if rank else [])])
		write_function(f"{path}/load", f"""
team add {team} {{"text":"[Lobby]","color":"dark_gray"}}
team modify {team} friendlyFire false
team modify {team} collisionRule never
team modify {team} color gray
team modify {team} prefix ["",{badges}," "]
""")

	# Players of one prestige are opponents in these modes, so an invisible one must stay unseen
	for rank in RANKS:
		write_function(f"{path}/load", f"""
team add {game_team(rank)} {{"text":"[Prestige {LEVELS[rank - 1].numeral}]"}}
team modify {game_team(rank)} seeFriendlyInvisibles false
team modify {game_team(rank)} prefix ["",{badge(f"prestige_{rank}")}," "]
""")

	# /team/lobby (as a detached player, every tick: joining the team one is already in would send its packets again)
	lobby_lines: str = "\n".join(
		f"execute if score @s {ns}.prestige matches {rank} run team join {lobby_team(rank)} @s[team=!{lobby_team(rank)}]" for rank in RANKS
	)
	write_function(f"{path}/lobby", f"""
execute unless score @s {ns}.prestige matches 1.. run return run team join {lobby_team(0)} @s[team=!{lobby_team(0)}]
{lobby_lines}
""")

	# /team/game (as an attached player, who is in no team)
	write_function(f"{path}/game", "\n".join(
		f"execute if score @s {ns}.prestige matches {rank} run team join {game_team(rank)} @s" for rank in RANKS
	))

	# /team/leave_mode
	write_function(f"{path}/leave_mode", f"""
team leave @a[tag=!detached]
execute as @a[tag=!detached,scores={{{ns}.prestige=1..}}] run function {path}/game
""")


def lobby_team(rank: int) -> str:
	""" Team of the detached players of a rank, 0 being no prestige. The player list sorts teams by name, and the `z` puts the lobby after everyone in game. """
	ns: str = Mem.ctx.project_id
	return f"{ns}.z_lobby.prestige.{rank}" if rank else f"{ns}.z_lobby"


def game_team(rank: int) -> str:
	return f"{Mem.ctx.project_id}.prestige.{rank}"

