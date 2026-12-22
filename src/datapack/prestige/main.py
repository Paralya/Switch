""" Prestige: a player gives up their Sapphires and every upgrade for a badge and a permanent bonus, in front of everyone. """
# Imports
import json

from stewbeet import Mem, write_function

from ..modes.emit import badge
from ..shop.shared_memory import INITIALIZE_SHOP_SCORES_PATH, RESET_SHOP_SCORES_PATH
from .ceremony import write_ceremony
from .definitions import RANKS
from .menu import progress_bars, write_menu
from .stock import write_stock
from .teams import write_teams


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige"
	write_teams()
	write_stock()
	write_menu()
	write_ceremony()

	badges: str = ",".join(['{"text":""}', *(badge(f"prestige_{rank}") for rank in RANKS)])
	write_function(f"{path}/load", f"""
scoreboard objectives add {ns}.prestige dummy
scoreboard objectives add {ns}.prestige.spent dummy
function {path}/team/load
data modify storage {ns}:prestige badges set value [{badges}]
data modify storage {ns}:prestige bars set value {json.dumps(progress_bars())}
""")

	# A player seen for the first time is credited with what they own, as if they had just bought it
	write_function(f"{ns}:{INITIALIZE_SHOP_SCORES_PATH}", f"execute unless score @s {ns}.prestige.spent matches -2147483648.. run function {path}/credit")
	write_function(f"{path}/credit", f"""
function {path}/take_stock
scoreboard players operation @s {ns}.prestige.spent = #owned_price {ns}.data
""")

	# /apply (as the player, at the impact of their ceremony)
	write_function(f"{path}/apply", f"""
tag @s remove {ns}.prestige.pending
scoreboard players set @s {ns}.money 0
scoreboard players set @s {ns}.money_rest 0
scoreboard players set @s {ns}.prestige.spent 0
function {ns}:{RESET_SHOP_SCORES_PATH}
scoreboard players add @s {ns}.prestige 1

execute if entity @s[tag=detached] run function {path}/team/lobby
execute unless entity @s[tag=detached] run function {path}/team/game
function {ns}:stats/util_update_player
""")

