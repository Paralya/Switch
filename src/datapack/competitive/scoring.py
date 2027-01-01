""" How each game gives its points: which rule it follows, and the commands of every rule.

A rule runs once, when the game ends, on the players tagged {ns}.competitive.player, who hold LOSING_POINTS in {ns}.competitive.earned.
"""
# Imports
from dataclasses import dataclass

# Constants
LOSING_POINTS: int = 2
""" Points of a player outside the winning side. """

RULE_OF_MODE: dict[str, str] = {
	"pitch_creep": "escape", "creeper_apocalypse": "escape", "warden_escape": "escape",

	"block_party": "survival", "bombardement": "survival", "castagne": "survival", "cigogne": "survival", "fireblast": "survival",
	"fish_fight": "survival", "memory_mine": "survival", "mlg_a_coudre": "survival", "moutron": "survival", "pillars_of_fortune": "survival",
	"pitchout": "survival", "spleef": "survival", "sus_ouistiti": "survival", "tnt_run": "survival",

	"build_battle": "points", "de_a_coudre": "points", "feed_fast": "points", "shoot_da_sheep": "points",
	"simultaneous_jump": "points", "snowball_painter": "points",
	"one_shot": "kills", "thunder_spear": "kills",
	"minigolf": "strokes",
	"race": "race",

	"capture_the_flag": "teams", "glassrunner": "teams", "layers_2_teams": "teams", "layers_4_teams": "teams", "protect_the_king": "teams",
	"rush_the_flag": "teams", "rush_the_point": "teams", "sheepwars": "teams",
	"laser_game": "laser",
	"beat_the_kings": "kings", "gay_shooter": "shooters", "murder_mystery": "murder", "panic_chase": "hunters", "spectres_game": "spectres",
	"infected": "winners", "traitors_game": "winners",
}
""" Mode id -> rule. A mode missing here and in `NOT_IN_SESSIONS` fails the build. """

NOT_IN_SESSIONS: frozenset[str] = frozenset({"call_of_duty"})
""" Modes that a competitive session does not offer. """


# Classes
@dataclass(frozen=True, kw_only=True)
class Side:
	""" Players who win together, the dead ones included, as soon as the engine names one of them a winner. """
	players: tuple[str, ...]
	""" Selector arguments of each of its teams, such as a king and their guards. """
	points: int = 8
	""" 10 for a side always smaller than the other. """


# Functions
def point_rules(ns: str) -> dict[str, str]:
	""" Commands of each rule. A ranking rule fills {ns}.competitive.key, the highest being the best. """
	key: str = f"{ns}.competitive.key"
	players: str = f"@a[tag={ns}.competitive.player"
	rank: str = f"function {ns}:competitive/points/rank"
	return {
		"escape": f"""
scoreboard players set {players}] {ns}.competitive.earned 1
scoreboard players set {players},tag={ns}.end_winner] {ns}.competitive.earned 5""",

		"winners": f"scoreboard players set {players},tag={ns}.end_winner] {ns}.competitive.earned 8",

		"survival": f"""
execute as {players}] run scoreboard players operation @s {key} = @s {ns}.competitive.out
scoreboard players set {players},scores={{{ns}.competitive.out=0}}] {key} 1000000000
scoreboard players set {players},tag={ns}.end_winner] {key} 2000000000
{rank}""",

		"points": f"execute as {players}] run scoreboard players operation @s {key} = @s {ns}.temp.points\n{rank}",
		"kills": f"execute as {players}] run scoreboard players operation @s {key} = @s {ns}.temp.kills\n{rank}",

		"strokes": f"""
# A player who lost their ball holds no stroke
scoreboard players set {players}] {key} -1000000
execute as {players},scores={{golf_ball.shots=1..}}] store result score @s {key} run scoreboard players get @s golf_ball.shots
execute as {players},scores={{golf_ball.shots=1..}}] run scoreboard players operation @s {key} *= #-1 {ns}.data
{rank}""",

		"race": f"""
execute as {players}] run scoreboard players operation @s {key} -= @s {ns}.temp.pv_classement
{rank}""",

		"teams": sides_rule(ns, *(
			Side(players=tuple(f"team={ns}.{team}" for team in teams)) for teams in (
				("temp.red", "temp.red_king"), ("temp.blue", "temp.blue_king"), ("temp.green", "temp.green_king"), ("temp.yellow", "temp.yellow_king"),
				("rush_the_point.red",), ("rush_the_point.blue",), ("glassrunner.red",), ("glassrunner.blue",),
			)
		)),
		"laser": sides_rule(ns, Side(players=(f"scores={{{ns}.alive=10}}",)), Side(players=(f"scores={{{ns}.alive=11}}",))),
		"kings": sides_rule(ns, Side(players=(f"team={ns}.temp.civil",)), Side(players=(f"team={ns}.temp.king",), points=10)),
		"shooters": sides_rule(ns, Side(players=(f"team={ns}.temp.gays",)), Side(players=(f"team={ns}.temp.shooters",), points=10)),
		"murder": sides_rule(ns, Side(players=(f"scores={{{ns}.temp.role=1..2}}",)), Side(players=(f"scores={{{ns}.temp.role=3}}",), points=10)),
		"hunters": sides_rule(ns, Side(players=(f"team={ns}.temp.mouse",)), Side(players=(f"team={ns}.temp.hunter",), points=10)),
		"spectres": sides_rule(ns, Side(players=(f"team={ns}.temp.visible",)), Side(players=(f"team={ns}.temp.spectre",), points=10)),
	}


def sides_rule(ns: str, *sides: Side) -> str:
	""" Commands giving a side its points when one of its players won. """
	players: str = f"@a[tag={ns}.competitive.player"
	return "\n".join(
		f"execute if entity {players},tag={ns}.end_winner,{winner}] run scoreboard players set {players},{member}] {ns}.competitive.earned {side.points}"
		for side in sides for winner in side.players for member in side.players
	)

