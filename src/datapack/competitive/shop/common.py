""" What the pages, the purchases and the gifts of the shop share: the goods, the refusals and the payment. """
# Imports
from dataclasses import dataclass

from stewbeet import JsonDict, Mem

from ..definitions import Trigger
from ..texts import tell, value
from ..topaz import TOPAZ
from .prices import RISE

# Constants
NOTICES: dict[str, tuple[str, str]] = {
	"poor": ("Votre groupe n'a pas assez de Topaz.", "Your group does not have enough Topaz."),
	"closed": ("Ces achats se font pendant un vote.", "This is sold during a vote."),
	"strengthened": ("Votre vote est déjà renforcé.", "Your vote is already strengthened."),
	"boosted": ("Les votes de ce jeu sont déjà doublés.", "The votes of this game are already doubled."),
	"halved": ("Les votes de ce jeu sont déjà divisés par 2.", "The votes of this game are already halved."),
	"cursed": ("Le vote de ce joueur est déjà négatif.", "The vote of this player is already negative."),
	"changed": ("Le prix vient de changer.", "The price has just changed."),
	"away": ("Ce joueur n'est pas dans la session.", "This player is not in the session."),
	"limit": ("Votre groupe ne peut pas donner autant avant la fin de la prochaine partie.", "Your group cannot give that much before the end of the next game."),
	"frozen": ("Les dons sont fermés depuis que le classement est caché.", "Gifts are closed since the ranking is hidden."),
}
""" Why the shop refuses, in French then in English. """


# Classes
@dataclass(frozen=True, kw_only=True)
class Bonus:
	""" What strengthens the player's own vote. """
	name: str
	extra: int
	""" Votes on top of theirs. """
	fr: str
	en: str


@dataclass(frozen=True, kw_only=True)
class Effect:
	""" What applies to every vote of a game. """
	name: str
	notice: str
	trigger: Trigger
	fr: str
	en: str


BONUSES: tuple[Bonus, ...] = (
	Bonus(name="double", extra=1, fr="un double vote", en="a double vote"),
	Bonus(name="triple", extra=2, fr="un triple vote", en="a triple vote"),
)
EFFECTS: tuple[Effect, ...] = (
	Effect(name="boost", notice="boosted", trigger=Trigger.BOOST, fr="double les votes de ", en="doubles the votes of "),
	Effect(name="halve", notice="halved", trigger=Trigger.HALVE, fr="divise par 2 les votes de ", en="halves the votes of "),
)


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
		cost: A command that sets #cost, none when it is already set.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	return f"""{cost}
execute store success score #paid {ns}.competitive run function {ns}:competitive/topaz/pay
execute if score #paid {ns}.competitive matches 0 run function {path}/notice/poor
execute if score #paid {ns}.competitive matches 0 run return run function {path}/main"""


def buy(good: str) -> str:
	""" Commands that sell a good of START_PRICES at the price the player read, then raise it. """
	ns: str = Mem.ctx.project_id
	price: str = f"#price_{good} {ns}.competitive"
	return f"""{refuse(f"unless score @s {ns}.competitive.seen_{good} = {price}", "changed")}
{pay(f"scoreboard players operation #cost {ns}.competitive = {price}")}
scoreboard players add {price} {RISE}
function {ns}:competitive/stalls/show_prices"""


def announce(fr: list[JsonDict | str], en: list[JsonDict | str]) -> str:
	""" What the whole group reads and hears of a purchase, then the shop again. Its executor is the buyer, and #cost what was paid. """
	ns: str = Mem.ctx.project_id
	group: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	buyer: JsonDict = {"selector": "@s", "color": "yellow"}
	return f"""{tell(
		group,
		[buyer, " ", *fr, " pour ", value("#cost"), TOPAZ, ". Il en reste ", value("#topaz"), TOPAZ, "."],
		[buyer, " ", *en, " for ", value("#cost"), TOPAZ, ". ", value("#topaz"), TOPAZ, " left."],
	)}
execute as {group} at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 1 1.4
function {ns}:competitive/shop/main"""

