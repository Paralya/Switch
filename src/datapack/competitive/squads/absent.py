""" The player who touches nothing while it is their turn: it passes, and they are left out of the next ones until they press a key. """
# Imports
from stewbeet import Mem, write_function

from ..texts import tell

# Constants
ABSENT_TICKS: int = 200
""" Least time without a key and without a move of the view, which is read once a second. """


# Functions
def write_absence() -> None:
	""" Write turns/is_absent, run at every tick as each player whose turn it is, and turns/leave_out, as one whose turn passed for that. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads/turns"
	idle: str = f"{ns}.competitive.idle"
	view: str = f"{ns}.competitive.view"
	write_function(f"{path}/is_absent", f"""
execute if predicate {ns}:presses_a_key run scoreboard players set @s {idle} 0
scoreboard players add @s {idle} 1
scoreboard players operation #idle_part {ns}.competitive = @s {idle}
scoreboard players operation #idle_part {ns}.competitive %= #20 {ns}.data
execute unless score #idle_part {ns}.competitive matches 0 run return fail

execute store result score #view {ns}.competitive run data get entity @s Rotation[0] 100
execute store result score #pitch {ns}.competitive run data get entity @s Rotation[1] 100
scoreboard players operation #view {ns}.competitive += #pitch {ns}.competitive
execute unless score #view {ns}.competitive = @s {view} run scoreboard players set @s {idle} 0
scoreboard players operation @s {view} = #view {ns}.competitive

execute if score @s {idle} matches {ABSENT_TICKS}.. run return 1
return fail
""")

	group: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	absent: dict[str, str] = {"selector": "@s", "color": "yellow"}
	write_function(f"{path}/leave_out", f"""
tag @s add {ns}.absent
{tell(
	group,
	[absent, " ne touche à rien, son tour passe\nUne touche de déplacement suffit pour revenir"],
	[absent, " is away, so their turn passes\nAny movement key brings them back"],
)}
""")

