""" Ticks of the first login, shared by the functions, the scenes, the sounds and the screen effect.

The cube of the server's logo comes up to a new player over the lobby, who turns it with their eyes and clicks on their language.
Its faces open on six maps, one after the other, where they see themselves play, then the letters of SWITCH open on the lobby.
"""
# Imports
from dataclasses import dataclass

# Constants
CUBE_SIDE: float = 1.7
CUBE_AHEAD: float = 3.3
CUBE_PITCH: float = 13 * 360 / 256
""" Side of the cube of the choice in blocks, then how far its middle is from the eyes of the player, in front of them and in degrees below.
The game sends an angle in 256ths of a turn, so this one reaches a camera without being rounded. """

BEAT_TICKS: int = 7

PATIENCE: int = 600
""" Ticks at most before the cube comes for a client that never says it has loaded the lobby. """
CURTAIN_TICKS: int = 40
""" Ticks of black left once the client is ready, during which the end of the lobby and its sky appear. """

BUILD_TICKS: tuple[int, int] = (7, 40)
""" First and last tick of the choice at which the cube comes closer. """
PLACE_TICKS: tuple[int, int, int, int] = (42, 46, 49, 53)
""" Its letters come after: F, R, E, N. """
HIT_TICK: int = 56
""" The cube is complete, on the first beat of a bar, and a click counts from there on. """

CLICK_TICKS: int = 16
""" Ticks from the departure to the first map. """
TURNED_TICK: int = 8
""" The face of the language is right in front of the eyes of the player. """
TAKE_TICK: int = 11
""" From there on the screen effect draws the cube over the one of the choice, which can then leave the lobby. """
LAND_TICKS: int = 26
""" Ticks from the moment the camera reaches a map, hidden by the cube, to the moment its picture fills the screen. """
LIVE_TICKS: int = 80
""" Ticks the picture of a map fills the screen. """
LEAVE_TICKS: int = 6
""" Ticks the camera stays in a map while the face closes on it. """
STAY_TICKS: int = LAND_TICKS + LIVE_TICKS + LEAVE_TICKS
""" Ticks the camera spends in each map, sixteen beats. """
LOBBY_TICK: int = CLICK_TICKS + 6 * STAY_TICKS
""" The camera leaves the last map for the lobby. """

OPEN_TICK: int = LOBBY_TICK + LAND_TICKS
""" The screen is black, and the letters start to open it on the lobby. """
LETTER_TICKS: tuple[int, ...] = tuple(OPEN_TICK + delay for delay in (0, 4, 7, 11, 14, 18))
GROW_TICK: int = OPEN_TICK + 4 * BEAT_TICKS
WELCOME_TICK: int = OPEN_TICK + 8 * BEAT_TICKS
""" The letters have grown until the lobby fills the screen. """
FADE_TICK: int = OPEN_TICK + 14 * BEAT_TICKS
END_TICK: int = OPEN_TICK + 16 * BEAT_TICKS
""" The screen turns black, then the player is where they start to play. """
WAKE_TICKS: int = 20
""" Ticks the black takes to open there. """


# Classes
@dataclass(frozen=True)
class World:
	""" A map behind a face of the cube, and the title shown there, in French then in English. """
	map: str
	mode: tuple[str, str]
	rule: tuple[str, str]


WORLDS: tuple[World, ...] = (
	World(map="bombardement", mode=("Bombardement", "Bombardment"), rule=("Esquivez les boulets de canon", "Dodge the cannonballs")),
	World(map="spleef_1", mode=("Spleef", "Spleef"), rule=("Creusez sous les autres", "Dig under the other players")),
	World(map="gay_shooter", mode=("Guy Shooter", "Guy Shooter"), rule=("Archers contre grimpeurs", "Archers versus climbers")),
	World(map="traitor_original", mode=("Traitors Game", "Traitors Game"), rule=("Des traîtres parmi vous", "Traitors are hiding among you")),
	World(
		map="pillars_of_fortune", mode=("Pillars of Fortune", "Pillars of Fortune"),
		rule=("Des objets au hasard", "You receive random items"),
	),
	World(map="ancienne_egypte_2013", mode=("Infected", "Infected"), rule=("Survivez jusqu'aux renforts", "Survive until help arrives")),
)
LOBBY_MAP: str = "switch_space"
""" The map rebuilt from the lobby, whose chunks the journey needs too. """

