""" The first seconds on the ground: nobody pushes anybody, since a mode often lands many players on the same spot. """
# Imports
import re

from stewbeet import Mem, write_function

from ..prestige.definitions import RANKS
from ..prestige.teams import game_team

# Constants
LANDING_SECONDS: int = 6
""" The first of these seconds is counted less than a second after the landing, so the players get 5 full ones. """


# Functions
def write_landing() -> None:
	""" Write the functions that take the collisions off when a game starts, and give each team its own rule back. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:engine/landing"
	rules: list[tuple[str, str, str]] = pushing_teams()
	prestige_teams: list[str] = [game_team(rank) for rank in RANKS]

	# /landing/start (once the mode dealt its teams, a player without one needing a team to be left alone)
	write_function(f"{path}/start", "\n".join((
		f"scoreboard players set #landing {ns}.data {LANDING_SECONDS}",
		f'team add {ns}.landing {{"text":"[Landing]"}}',
		f"team modify {ns}.landing collisionRule never",
		f"team modify {ns}.landing seeFriendlyInvisibles false",
		f"team join {ns}.landing @a[tag=!detached,team=]",
		*(f"team modify {team} collisionRule never" for team in prestige_teams),
		*(f'execute if data storage {ns}:main {{current_game:"{mode}"}} run team modify {team} collisionRule never' for mode, team, _ in rules),
	)))

	# /landing/second
	write_function(f"{path}/second", f"""
scoreboard players remove #landing {ns}.data 1
execute if score #landing {ns}.data matches 0 run function {path}/end
""")

	# /landing/end
	write_function(f"{path}/end", "\n".join((
		f"team empty {ns}.landing",
		*(f"team modify {team} collisionRule always" for team in prestige_teams),
		*(f'execute if data storage {ns}:main {{current_game:"{mode}"}} run team modify {team} collisionRule {rule}' for mode, team, rule in rules),
	)))


def pushing_teams() -> list[tuple[str, str, str]]:
	""" Mode, team and collision rule of every team that a mode puts players in, but those that never push. """
	ns: str = Mem.ctx.project_id
	teams: dict[str, set[str]] = {}
	rules: dict[tuple[str, str], str] = {}
	for name, function in Mem.ctx.data.functions.items():
		if not name.startswith(f"{ns}:modes/"):
			continue
		mode: str = name.split("/")[1]
		teams.setdefault(mode, set()).update(re.findall(r"team join (\S+) @[aprs]", function.text))
		rules.update({(mode, team): rule for team, rule in re.findall(r"team modify (\S+) collisionRule (\w+)", function.text)})

	return [
		(mode, team, rule) for mode in sorted(teams) for team in sorted(teams[mode])
		if (rule := rules.get((mode, team), "always")) != "never"
	]

