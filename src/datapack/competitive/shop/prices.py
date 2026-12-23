""" The prices of the goods, shared by every group: a purchase raises the price of its good, and each game lowers them all. """
# Imports
from stewbeet import Mem, write_function

from ..objects.definitions import GOODS

# Constants
RISE: int = 4
""" Added by a purchase. """
FALL: int = 1
""" Taken off after each game. """


# Functions
def write_prices() -> None:
	""" Write shop/prices/reset, shop/prices/fall, then shop/prices/see, which gives the prices to a page and remembers what the player read. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop/prices"
	write_function(f"{path}/reset", "\n".join(f"scoreboard players set #price_{good.key} {ns}.competitive {good.price}" for good in GOODS))
	write_function(f"{path}/fall", "\n".join((
		*(
			f"execute if score #price_{good.key} {ns}.competitive matches {good.price + FALL}.. run scoreboard players remove #price_{good.key} {ns}.competitive {FALL}"
			for good in GOODS
		),
		f"function {ns}:competitive/stalls/show_prices",
	)))
	write_function(f"{path}/see", "\n".join(
		f"scoreboard players operation @s {ns}.competitive.seen_{good.key} = #price_{good.key} {ns}.competitive\n"
		f"execute store result storage {ns}:competitive temp.shop.price_{good.key} int 1 run scoreboard players get #price_{good.key} {ns}.competitive"
		for good in GOODS
	))

