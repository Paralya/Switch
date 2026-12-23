""" What the purchases and the gifts of the shop share: the refusals, the payment and what the group is told. """
# Imports
from stewbeet import Mem, TextComponent

from ..texts import tell, value
from ..topaz import TOPAZ

# Constants
NOTICES: dict[str, tuple[str, str]] = {
	"poor": ("Votre groupe n'a pas assez de Topaz", "Your group does not have enough Topaz"),
	"own": ("C'est votre groupe", "This is your own group"),
	"changed": ("Le prix vient de changer", "The price has just changed"),
	"away": ("Il n'y a personne à qui donner", "There is nobody to give to"),
	"limit": ("Votre groupe ne peut pas donner autant avant la fin de la prochaine partie", "Your group cannot give that much before the end of the next game"),
	"frozen": ("Les dons sont fermés depuis que le classement est caché", "Gifts are closed since the ranking is hidden"),
}
""" Why the shop refuses, in French then in English. """


# Functions
def guard() -> str:
	""" First lines of every purchase. """
	ns: str = Mem.ctx.project_id
	return f"execute unless score #state {ns}.competitive matches 2 run return fail\nexecute unless score @s {ns}.competitive.group matches 1.. run return fail"


def refuse(condition: str, notice: str) -> str:
	path: str = f"{Mem.ctx.project_id}:competitive/shop"
	return f"execute {condition} run function {path}/notice/{notice}\nexecute {condition} run return run function {path}/main"


def pay(cost: str) -> str:
	""" Commands of a purchase that go back to the shop when the group cannot pay.

	Args:
		cost: A command that sets #cost.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	return f"""{cost}
execute store success score #paid {ns}.competitive run function {ns}:competitive/topaz/pay
execute if score #paid {ns}.competitive matches 0 run function {path}/notice/poor
execute if score #paid {ns}.competitive matches 0 run return run function {path}/main"""


def tell_members(fr: list[TextComponent], en: list[TextComponent]) -> str:
	""" Commands that tell the group of the player running them, and nobody else, what they did with its Topaz, then what is left on a line of its own. """
	ns: str = Mem.ctx.project_id
	group: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	player: TextComponent = {"selector": "@s", "color": "yellow"}
	return f"""{tell(
		group,
		[player, " ", *fr, "\nIl reste ", value("#topaz"), TOPAZ, " à votre groupe"],
		[player, " ", *en, "\nYour group has ", value("#topaz"), TOPAZ, " left"],
	)}
execute as {group} at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 0.35 1.1"""

