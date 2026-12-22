""" Rules and levels of the prestige, shared by the functions, the badges and the ceremony. """
# Imports
from dataclasses import dataclass

# Constants
PRESTIGE_COST: int = 5000
""" Sapphires to spend in the shops, refunds taken off, before each prestige. """

BONUS_PERCENT: int = 20
""" Added to every Sapphire gain, per prestige. """

SEAT_TICK: int = 22
""" Ticks of the ceremony, from the moment the screens are sucked in. The viewers reach the stage at this one, behind a black screen. """
REVEAL_TICK: int = 48
ORBIT_TICK: int = 150
CONVERGE_TICK: int = 200
IMPLODE_TICK: int = 230
IMPACT_TICK: int = 244
TITLE_TICK: int = 262
LANDING_TICK: int = 268
""" The title falls onto the screen from the first of these ticks to the second. """
FADE_TICK: int = 380
RETURN_TICK: int = 402
END_TICK: int = 424

BEAT_TICKS: tuple[int, ...] = (60, 78, 96, 114, 132)
BEAT_REACHES: tuple[int, ...] = (12, 32, 62, 110, 320)
""" Heartbeats of the opening, and how many blocks around the spawn each one lights. """

BEAM_TICK: int = LANDING_TICK + 4
BEAM_STEP: int = 2
""" The two light beams of the first level appear at this tick, those of the next ones BEAM_STEP ticks apart. """

SPAWN: tuple[float, float, float] = (0.5, 69, 0.5)
""" Where the hero stands at first: the spawn of the lobby, under the open roof of its kiosk. """

LIFT_RAMP: int = 40
LIFT_PUSH: int = 1250
""" From ORBIT_TICK the hero climbs LIFT_PUSH / 100000 of a block per tick faster during LIFT_RAMP ticks, then slows down as long. """

LIFT_HEIGHT: float = LIFT_RAMP**2 * LIFT_PUSH / 100000

LOOK_SPAWN: float = 3
LOOK_TOP: float = 4.4
""" Blocks above the spawn, then above the top of the climb, that the first and the last camera moves keep in the middle of the screen. """

SUBTITLE_DROP: int = 48
""" GUI pixels from the line of an action bar down to the lower cinema bar, where the chat covers nothing. """


# Classes
@dataclass(frozen=True)
class PrestigeLevel:
	""" A level with its own badge, `assets/textures/switch_badges/prestige_<rank>.png`. """
	numeral: str
	accent: str
	""" Colour of its light beams, of the title and of the fireworks. """
	block: str
	""" What the hero stands on once they reach it. """


LEVELS: tuple[PrestigeLevel, ...] = (
	PrestigeLevel(numeral="I", accent="#ff9a4a", block="waxed_copper_block"),
	PrestigeLevel(numeral="II", accent="#c4d6ee", block="iron_block"),
	PrestigeLevel(numeral="III", accent="#ffc928", block="gold_block"),
	PrestigeLevel(numeral="IV", accent="#35e08a", block="emerald_block"),
	PrestigeLevel(numeral="V", accent="#4fe6f2", block="diamond_block"),
	PrestigeLevel(numeral="VI", accent="#4a7bff", block="lapis_block"),
	PrestigeLevel(numeral="VII", accent="#b45cff", block="amethyst_block"),
	PrestigeLevel(numeral="VIII", accent="#ff3f5e", block="redstone_block"),
	PrestigeLevel(numeral="IX", accent="#8d5bd6", block="crying_obsidian"),
	PrestigeLevel(numeral="X", accent="#ffe9b0", block="beacon"),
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

