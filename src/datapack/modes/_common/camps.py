""" The camps of a game: who goes into which one, and the red and blue teams that several games share. """
# Imports
from stewbeet import Mem, write_function

from ..emit import badge


# Functions
def write_camps() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/_common"

	# /next_role {deal,roles} (as every player in turn, in a random order: #next_role goes from 1 to `roles`, then from 1 again)
	# A competitive session keeps its groups together instead, `deal` being "equal" for camps of the same size and "small" when the role 1 is a few players
	write_function(f"{path}/next_role", f"""
$execute if score #state {ns}.competitive matches 2 run return run function {ns}:competitive/camps/$(deal) {{roles:$(roles)}}
scoreboard players add #next_role {ns}.data 1
$execute unless score #next_role {ns}.data matches 1..$(roles) run scoreboard players set #next_role {ns}.data 1
""")

	# /assign_random_roles (macro: shared gay_shooter / panic_chase role kickoff: reset the counters then
	# hand out roles + items in random order. $(mode) is the caller's modes/<mode> function path.)
	write_function(f"{path}/assign_random_roles", f"""
scoreboard players set #next_role {ns}.data 0
scoreboard players set #next_player_id {ns}.data 0
$execute as @a[tag=!detached,sort=random] at @s run function $(mode)/roles
$execute as @a[tag=!detached] at @s run function $(mode)/give_items
""")

	# /setup_teams_red_blue {team} (creates {ns}.<team>.red and {ns}.<team>.blue with their name, color and badge; each mode sets its own team rules)
	write_function(f"{path}/setup_teams_red_blue", f"""
$team add {ns}.$(team).red {{"text":"[Red]","color":"red"}}
$team add {ns}.$(team).blue {{"text":"[Blue]","color":"blue"}}
$team modify {ns}.$(team).red color red
$team modify {ns}.$(team).blue color blue
$team modify {ns}.$(team).red prefix ["",{badge("red")}," "]
$team modify {ns}.$(team).blue prefix ["",{badge("blue")}," "]
""")

	# /setup_teams_green_yellow {team} (likewise, for the games with up to four camps)
	write_function(f"{path}/setup_teams_green_yellow", f"""
$team add {ns}.$(team).green {{"text":"[Green]","color":"green"}}
$team add {ns}.$(team).yellow {{"text":"[Yellow]","color":"yellow"}}
$team modify {ns}.$(team).green color green
$team modify {ns}.$(team).yellow color yellow
$team modify {ns}.$(team).green prefix ["",{badge("green")}," "]
$team modify {ns}.$(team).yellow prefix ["",{badge("yellow")}," "]
""")

	# /detect_2team_state (shared red/blue "who's left standing" check for the 2-team elimination modes
	# layers_2_teams / sheepwars: #game_state = 1 red wins, 2 blue wins, 3 nobody left; ends the timer)
	write_function(f"{path}/detect_2team_state", f"""
# On regarde l'état de la partie
scoreboard players set #game_state {ns}.data 0
execute if entity @a[tag=!detached,gamemode=!spectator,team={ns}.temp.red] unless entity @a[tag=!detached,gamemode=!spectator,team=!{ns}.temp.red] run scoreboard players add #game_state {ns}.data 1
execute if entity @a[tag=!detached,gamemode=!spectator,team={ns}.temp.blue] unless entity @a[tag=!detached,gamemode=!spectator,team=!{ns}.temp.blue] run scoreboard players add #game_state {ns}.data 2
execute unless entity @a[tag=!detached,gamemode=!spectator] run scoreboard players add #game_state {ns}.data 3

# 1 = Victoire Rouge
# 2 = Victoire Bleue
# 3 = Plus personne

# Cas de fin de partie
execute if score #game_state {ns}.data matches 1..3 run scoreboard players set #remaining_time {ns}.data 0
""")

