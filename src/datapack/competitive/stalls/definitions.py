""" The eight stands of the shop: where they are, what their label says and what a click on them does. """
# Imports
from dataclasses import dataclass

from ...utils.camera import Point
from ..definitions import PALACE_Z, Trigger
from ..objects.definitions import GOODS
from .displays import Alcove


# Classes
@dataclass(frozen=True, kw_only=True)
class Stand:
	key: str
	""" The one of the good it sells, if it sells one of GOODS. """
	alcove: Alcove
	title: dict[str, str]
	effect: dict[str, str]
	trigger: int
	""" Sent by a click anywhere on it. """
	price: dict[str, str] | None = None
	""" Written on the label of a stand whose price depends on the group. """


# Functions
def good_trigger(key: str) -> int:
	return Trigger.BUY + [good.key for good in GOODS].index(key)


# Constants
FROM_ONE: dict[str, str] = {"fr": "dès 1", "en": "from 1"}

STANDS: tuple[Stand, ...] = (
	Stand(
		key="point", alcove=Alcove(x=21, side=-1), trigger=Trigger.BUY_POINT, price=FROM_ONE,
		title={"fr": "+1 POINT", "en": "+1 POINT"}, effect={"fr": "Plus cher à chaque achat du groupe", "en": "More expensive each time"},
	),
	Stand(
		key="double", alcove=Alcove(x=29, side=-1), trigger=good_trigger("double"),
		title={"fr": "DOUBLE VOTE", "en": "DOUBLE VOTE"}, effect={"fr": "Le vote d'un joueur compte 2 fois", "en": "One player's vote counts twice"},
	),
	Stand(
		key="triple", alcove=Alcove(x=37, side=-1), trigger=good_trigger("triple"),
		title={"fr": "TRIPLE VOTE", "en": "TRIPLE VOTE"}, effect={"fr": "Le vote d'un joueur compte 3 fois", "en": "One player's vote counts 3 times"},
	),
	Stand(
		key="gift", alcove=Alcove(x=45, side=-1), trigger=Trigger.CHOOSE_RECEIVER, price=FROM_ONE,
		title={"fr": "DONNER DES TOPAZ", "en": "GIVE TOPAZ"}, effect={"fr": "Au groupe de votre choix", "en": "To the group you choose"},
	),
	Stand(
		key="curse", alcove=Alcove(x=21, side=1), trigger=good_trigger("curse"),
		title={"fr": "VOTE NÉGATIF", "en": "NEGATIVE VOTE"}, effect={"fr": "Le vote de votre victime compte -1", "en": "The vote of your victim counts -1"},
	),
	Stand(
		key="boost", alcove=Alcove(x=29, side=1), trigger=good_trigger("boost"),
		title={"fr": "VOTES D'UN JEU x2", "en": "VOTES OF A GAME x2"}, effect={"fr": "Double le total d'un jeu", "en": "Doubles the total of a game"},
	),
	Stand(
		key="halve", alcove=Alcove(x=37, side=1), trigger=good_trigger("halve"),
		title={"fr": "VOTES D'UN JEU /2", "en": "VOTES OF A GAME /2"}, effect={"fr": "Divise par 2 le total d'un jeu", "en": "Halves the total of a game"},
	),
	Stand(
		key="objects", alcove=Alcove(x=45, side=1), trigger=Trigger.OBJECTS,
		title={"fr": "VOS OBJETS", "en": "YOUR OBJECTS"}, effect={"fr": "Achetés ou gagnés aux enchères", "en": "Bought or won at the auctions"},
	),
)
STAND: dict[str, Stand] = {stand.key: stand for stand in STANDS}

HITBOX: tuple[float, float] = (5.7, 3.6)
""" Width and height of what is clicked, which covers all that a stand shows. """

DOOR: tuple[float, float] = (11.4, 107.6)
""" x and height of the middle of the sign over the way in. """
TREASURE: Point = (47.5, 104.5, PALACE_Z + 0.5)
""" The Topaz at the end of the aisle. """

SHOP: str = f"x=14,y=95,z={PALACE_Z - 12},dx=42,dy=20,dz=25"
""" Selector arguments of who is in the shop. """
REACH: int = 7
""" Blocks at which they look and click, from their feet to the middle of the bottom of a hitbox. The engine takes it back before each game. """

LIFTS: tuple[float, ...] = (0.09, 0.05, 0.02)
""" How much higher what a stand sells goes at each step while a player looks at it. """
PRICE: str = "#FFE04A"
""" Color of the prices. """

