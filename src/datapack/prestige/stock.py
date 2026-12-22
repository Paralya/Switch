""" What a player owns across every shop: counted before a prestige, and wiped by it. """
# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_function

from ..shop.shared_memory import ordered_shops


# Classes
@dataclass(frozen=True)
class Purchase:
	""" One upgrade level or one choice that a player can pay for. """
	owned: str
	""" Objective and range of the score of a player who has it. """
	price: int
	icon: str
	""" Item model of its picture. """


# Functions
def write_stock() -> None:
	""" Write the inventory of a player's purchases. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/take_stock"

	# /take_stock (as a player: #owned and #owned_price {ns}.data, and the pictures in storage {ns}:prestige relics)
	lines: str = "\n".join(
		f'execute if score @s {purchase.owned} run function {path}/add {{price:{purchase.price},icon:"{purchase.icon}"}}' for purchase in purchases()
	)
	write_function(path, f"""
scoreboard players set #owned {ns}.data 0
scoreboard players set #owned_price {ns}.data 0
data modify storage {ns}:prestige relics set value []
{lines}
""")
	write_function(f"{path}/add", f"""
scoreboard players add #owned {ns}.data 1
$scoreboard players add #owned_price {ns}.data $(price)
$data modify storage {ns}:prestige relics append value "$(icon)"
""")


def purchases() -> list[Purchase]:
	""" Everything the shops sell, in shop order. """
	ns: str = Mem.ctx.project_id
	found: list[Purchase] = []
	for shop_name, shop in ordered_shops().items():
		for upgrade_id, data in shop.items():
			objective: str = f"{ns}.{shop_name}.{upgrade_id}"
			if "choices" in data:
				found += [Purchase(f"{objective}.{choice['id']} matches 1", choice["price"], item_model(choice["icon"])) for choice in data["choices"] if choice["price"]]
				continue
			icons: list[str] = data.get("icons", [])
			found += [
				Purchase(f"{objective} matches {level}..", upgrade["price"], item_model(icons[min(level, len(icons) - 1)]))
				for level, upgrade in enumerate(data.get("upgrades", []), start=1)
			]
	return found


def item_model(icon: str) -> str:
	return icon if ":" in icon else f"{Mem.ctx.project_id}:{icon}"

