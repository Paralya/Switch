
# Imports
import json
from dataclasses import dataclass


# Classes
@dataclass(frozen=True, kw_only=True)
class KingTeam:
	""" A camp: the guards of the team {ns}.temp.<id> and their king, alone in {ns}.temp.<id>_king. """

	id: str
	""" English name of its color, which the bossbar and the text components also take. """

	fr: str
	king_color: str
	""" Team color of the king, darker than the one of the guards. """

	cap: int
	""" Dye of the guards' leather cap. """

	helmet: str
	""" Material of the king's helmet. """

	@property
	def arguments(self) -> str:
		""" What the macros of the mode take about a team. src/recolor.py turns its color into the one of the texts. """
		return json.dumps({"team": self.id, "name": f"{self.id.title()} King", "fr": self.fr, "color": self.id})


# Constants
TEAMS: tuple[KingTeam, ...] = (
	KingTeam(id="red", fr="rouge", king_color="dark_red", cap=0xFF0000, helmet="ruby"),
	KingTeam(id="blue", fr="bleu", king_color="dark_blue", cap=0x0000FF, helmet="sapphire"),
	KingTeam(id="green", fr="vert", king_color="dark_green", cap=0x00FF00, helmet="emerald"),
	KingTeam(id="yellow", fr="jaune", king_color="gold", cap=0xFFFF00, helmet="topaz"),
)
""" A game with N teams takes the N first ones. """

