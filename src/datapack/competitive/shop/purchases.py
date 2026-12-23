""" What a group buys: a point, which counts at once, or a good, which it keeps until one of its players uses it. """
# Imports
from stewbeet import Mem, write_function

from ..objects.definitions import GOODS, Good
from ..texts import value
from ..topaz import TOPAZ
from .common import guard, pay, refuse, tell_members
from .prices import RISE


# Functions
def write_purchases() -> None:
	""" Write shop/buy_point, then shop/buy_<key> for each good. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	set_cost: str = f"function {ns}:competitive/topaz/read\nscoreboard players operation #cost {ns}.competitive = #price {ns}.competitive"
	write_function(f"{path}/buy_point", f"""
{guard()}
{pay(set_cost)}
function {path}/add_point with storage {ns}:competitive temp
{tell_members(["achète 1 point pour ", value("#cost"), TOPAZ], ["buys 1 point for ", value("#cost"), TOPAZ])}
function {path}/main
""")
	write_function(f"{path}/add_point", f"""
$scoreboard players add #group_$(group) {ns}.competitive.points 1
$scoreboard players add #group_$(group) {ns}.competitive.bought 1
""")
	for good in GOODS:
		write_good(good)


def write_good(good: Good) -> None:
	""" Write shop/buy_<key>, which sells a good at the price the player read, then raises it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop/buy_{good.key}"
	price: str = f"#price_{good.key} {ns}.competitive"
	cost: str = f"scoreboard players operation #cost {ns}.competitive"
	write_function(path, f"""
{guard()}
{refuse(f"unless score @s {ns}.competitive.seen_{good.key} = {price}", "changed")}
{pay(f"{cost} = {price}")}
scoreboard players add {price} {RISE}
function {ns}:competitive/stalls/show_prices
function {path}_store with storage {ns}:competitive temp
{tell_members([f"achète {good.bought_fr} pour ", value("#cost"), TOPAZ], [f"buys {good.bought_en} for ", value("#cost"), TOPAZ])}
function {ns}:competitive/shop/main
{f"function {path}_aim" if good.key == "curse" else ""}
""")
	write_function(f"{path}_store", f"$scoreboard players add #group_$(group) {ns}.competitive.own_{good.key} 1")

	# The victim can be chosen at once, on a page nobody else sees
	if good.key == "curse":
		write_function(f"{path}_aim", f"""
function {ns}:competitive/shop/is_voting
execute if score #voting {ns}.competitive matches 1 run function {ns}:competitive/objects/choose_curse
""")

