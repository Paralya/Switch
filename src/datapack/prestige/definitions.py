""" Rules and levels of the prestige, shared by the functions, the badges and the ceremony. """
# Imports
from dataclasses import dataclass

# Constants
PRESTIGE_COST: int = 5000
""" Sapphires to spend in the shops, refunds taken off, before each prestige. """

BONUS_PERCENT: int = 20
""" Added to every Sapphire gain, per prestige. """

LIGHT_TICKS: int = 20
LOAD_TICKS: int = 40
""" Players of another dimension reach the lobby LIGHT_TICKS after its lights, as a client keeps those its chunks came with.
They then have LOAD_TICKS to load it before the first screen effect, which a change of dimension would start over. """

CALL_TICK: int = 1
""" Ticks of the ceremony. The screens start to be sucked in at this one. """
SEAT_TICK: int = 22
""" The viewers reach the stage, behind a black screen. """
REVEAL_TICK: int = 34

BEAT_STEP: int = 19
BEAT_REACHES: tuple[int, ...] = (12, 40, 110, 320)
BEAT_TICKS: tuple[int, ...] = tuple(REVEAL_TICK + 10 + BEAT_STEP * beat for beat in range(len(BEAT_REACHES)))
""" Heartbeats of the opening, and how many blocks around the spawn each one lights. """

ORBIT_TICK: int = BEAT_TICKS[-1] + BEAT_STEP
CONVERGE_TICK: int = ORBIT_TICK + 50
IMPLODE_TICK: int = ORBIT_TICK + 80
IMPACT_TICK: int = ORBIT_TICK + 94
TITLE_TICK: int = IMPACT_TICK + 18
LANDING_TICK: int = TITLE_TICK + 6
""" The title falls onto the screen from the first of these ticks to the second. """
CODA_TICK: int = LANDING_TICK + 50
CODA_TICKS: int = 62
CODA_RANK: int = 6
""" From this level on a ceremony plays its coda, a jingle and the line of the bonus, which lasts CODA_TICKS from CODA_TICK on.
The levels under it, which more players reach, do without, and end as much sooner. """
BONUS_TICK: int = CODA_TICK + 18
""" The bonus of the level is written under the badge. """

PAUSE_TICKS: int = 20
""" How long the badge holds still once all is said. """
FADE_TICK: int = CODA_TICK + CODA_TICKS + PAUSE_TICKS
RETURN_TICK: int = FADE_TICK + 16
END_TICK: int = RETURN_TICK + 16

BEAM_TICK: int = LANDING_TICK + 4
BEAM_STEP: int = 2
""" The two light beams of the first level appear at this tick, those of the next ones BEAM_STEP ticks apart. """

SPAWN: tuple[float, float, float] = (0.5, 69, 0.5)
""" Where the hero stands at first: the spawn of the lobby, under the open roof of its kiosk. """

MAX_HEROES: int = 4
""" Players who reach the same level together and share one ceremony. The others get the next one, right after. """

GROUPS: range = range(1, MAX_HEROES + 1)
""" Every number of heroes a ceremony may have. """

HERO_GAP: float = 1.4
""" Blocks between two heroes, side by side from west to east: they all pass through the open roof, and face the last camera. """

LIFT_RAMP: int = 40
LIFT_PUSH: int = 1250
""" From ORBIT_TICK the hero climbs LIFT_PUSH / 100000 of a block per tick faster during LIFT_RAMP ticks, then slows down as long. """

LIFT_HEIGHT: float = LIFT_RAMP**2 * LIFT_PUSH / 100000

LOOK_SPAWN: float = 3
LOOK_TOP: float = 4.4
""" Blocks above the spawn, then above the top of the climb, that the first and the last camera moves keep in the middle of the screen. """

SUBTITLE_DROP: int = 48
""" GUI pixels from the line of an action bar down to the lower cinema bar, where the chat covers nothing. """

ENTITY_LAG: int = 2
""" Ticks a client takes to show what an entity was told, where a screen effect follows the clock at once. """

CUT_TICKS: int = 5
""" How long the screen stays black after a cut: a mannequin sent elsewhere slides there in three ticks, after ENTITY_LAG. """

GIFT_LANDING: int = BEAT_TICKS[1] - ENTITY_LAG
GIFT_TICK: int = GIFT_LANDING - 9
GIFT_HELD: tuple[float, float, float] = (0, 1.22, -0.72)
GIFT_FALLEN: tuple[float, float, float] = (0, 0.32, -0.72)
""" Prestige I: the hero holds one Sapphire out above the spawn and lets go of it at GIFT_TICK. It is seen landing on the second heartbeat. """


# Classes
@dataclass(frozen=True)
class PrestigeLevel:
	""" A level with its own badge, `assets/textures/switch_badges/prestige_<rank>.png`. """
	numeral: str
	accent: str
	""" Colour of its light beams, of the title and of the fireworks. """


LEVELS: tuple[PrestigeLevel, ...] = (
	PrestigeLevel(numeral="I", accent="#ff9a4a"),
	PrestigeLevel(numeral="II", accent="#c4d6ee"),
	PrestigeLevel(numeral="III", accent="#ffc928"),
	PrestigeLevel(numeral="IV", accent="#35e08a"),
	PrestigeLevel(numeral="V", accent="#4fe6f2"),
	PrestigeLevel(numeral="VI", accent="#4a7bff"),
	PrestigeLevel(numeral="VII", accent="#b45cff"),
	PrestigeLevel(numeral="VIII", accent="#ff3f5e"),
	PrestigeLevel(numeral="IX", accent="#8d5bd6"),
	PrestigeLevel(numeral="X", accent="#ffe9b0"),
)
""" Rank 1 first. The last one is the highest prestige a player can reach. """

RANKS: range = range(1, len(LEVELS) + 1)


# Functions
def lifted(tick: float) -> float:
	""" Blocks the hero has climbed at a tick.

	>>> lifted(ORBIT_TICK), lifted(ORBIT_TICK + LIFT_RAMP), lifted(IMPACT_TICK) == LIFT_HEIGHT
	(0.0, 10.0, True)
	"""
	ramps: float = min(max((tick - ORBIT_TICK) / LIFT_RAMP, 0), 2)
	return LIFT_HEIGHT / 2 * (ramps**2 if ramps < 1 else 2 - (2 - ramps) ** 2)


def row(heroes: int) -> list[float]:
	""" How many blocks east of the middle each hero of a group stands.

	>>> row(1), row(2)
	([0.0], [-0.7, 0.7])
	"""
	return [round((index - (heroes - 1) / 2) * HERO_GAP, 2) for index in range(heroes)]

