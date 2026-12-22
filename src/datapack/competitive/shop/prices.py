""" The prices of what changes a vote, shared by every group: a purchase raises the price of its good, and each game lowers them all. """
# Imports
from stewbeet import Mem, write_function

# Constants
START_PRICES: dict[str, int] = {"curse": 12, "double": 8, "triple": 14, "boost": 23, "halve": 23}
""" Price of each good when a session opens, which is also its lowest one. """

RISE: int = 4
""" Added by a purchase. """
FALL: int = 1
""" Taken off after each game. """


# Functions
def write_prices() -> None:
	""" Write shop/prices/reset, shop/prices/fall, then shop/prices/see, which gives the prices to a page and remembers what the player read. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop/prices"
	write_function(f"{path}/reset", "\n".join(f"scoreboard players set #price_{good} {ns}.competitive {price}" for good, price in START_PRICES.items()))
	write_function(f"{path}/fall", "\n".join((
		*(
			f"execute if score #price_{good} {ns}.competitive matches {price + FALL}.. run scoreboard players remove #price_{good} {ns}.competitive {FALL}"
			for good, price in START_PRICES.items()
		),
		f"function {ns}:competitive/stalls/show_prices",
	)))
	write_function(f"{path}/see", "\n".join(
		f"scoreboard players operation @s {ns}.competitive.seen_{good} = #price_{good} {ns}.competitive\n"
		f"execute store result storage {ns}:competitive temp.shop.price_{good} int 1 run scoreboard players get #price_{good} {ns}.competitive"
		for good in START_PRICES
	))

