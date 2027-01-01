""" The games for single players that a session plays in groups, and what each of them changes for a group. """
# Imports
from dataclasses import dataclass


# Classes
@dataclass(frozen=True, kw_only=True)
class SquadGame:
	""" A game whose groups are teams, in a session where they hold two players or more. """
	fr: str
	en: str
	""" What a player reads at its start, below the names of their teammates. """
	fights: bool = False
	""" Whether its players hurt each other, which teammates cannot. """
	shared_score: str = ""
	""" Objective that the members of a group count together, where {ns} stands for the namespace. """
	takes_turns: bool = False
	""" Whether one member plays while the others watch through their eyes. """


# Constants
SQUAD_GAMES: dict[str, SquadGame] = {
	"castagne": SquadGame(fr="Le dernier groupe en vie gagne", en="The last group alive wins", fights=True),
	"pillars_of_fortune": SquadGame(fr="Le dernier groupe en vie gagne", en="The last group alive wins", fights=True),
	"sus_ouistiti": SquadGame(fr="Le dernier groupe en vie gagne", en="The last group alive wins", fights=True),
	"thunder_spear": SquadGame(fr="Vos kills comptent ensemble", en="Your kills count together", fights=True, shared_score="{ns}.temp.kills"),
	"one_shot": SquadGame(fr="Vos kills comptent ensemble", en="Your kills count together", fights=True, shared_score="{ns}.temp.kills"),
	"snowball_painter": SquadGame(fr="Vous peignez de la même couleur", en="You paint with the same color", shared_score="{ns}.temp.points"),
	"minigolf": SquadGame(
		fr="Une seule balle, vous jouez chacun votre tour", en="A single ball, and you play in turn", takes_turns=True, shared_score="golf_ball.shots",
	),
	"race": SquadGame(
		fr="Vous changez de pilote à chaque point de passage", en="You change drivers at every checkpoint", takes_turns=True,
	),
}
""" Mode id -> what it changes. """

MENTION: dict[str, str] = {"fr": ", en groupe", "en": ", in groups"}
""" After the votes of these games. """

TEAM_COLORS: dict[str, str] = {
	"red": "red", "blue": "blue", "lime": "green", "yellow": "yellow", "orange": "gold", "purple": "dark_purple", "light_blue": "aqua",
	"pink": "light_purple", "white": "white", "black": "dark_gray", "green": "dark_green", "cyan": "dark_aqua", "magenta": "light_purple",
	"brown": "dark_red", "gray": "gray", "light_gray": "gray",
}
""" Color of the names of a group for each dye of its banner, among the sixteen a team can have. """

ME: str = "competitive.me"
WAITING: str = "competitive.uncounted"
""" Tags {ns}.<name> held during one function: the player it runs as, and the ones it has still to deal with. """

