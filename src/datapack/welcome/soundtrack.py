""" Sounds of the cube, all of them from the game: its flight, its turns and its pixels. The scenes bring their own. """
# Imports
from math import log2, sqrt

from ..utils.score import Cue, play
from .definitions import LEAVE_TICKS, LOBBY_TICK, PLACE_TICKS, STAY_TICKS
from .scenes.main import SCENES
from .song import DEPARTURE_SONG, END_SONG, WAITING_SONG, WORLD_SONGS

# Constants
CHOICE_CUES: tuple[Cue, ...] = (
	Cue(tick=7, sound="entity.breeze.inhale", pitch=0.8),
	*(Cue(tick=tick, sound="block.wooden_trapdoor.open", volume=0.7, pitch=1.4) for tick in PLACE_TICKS),
	*WAITING_SONG,
)

REACH: int = 1_600_000
""" Blocks from which a sound of the journey is heard. The game lowers it from its full volume to nothing along them. """
ANCHORED: frozenset[str] = frozenset({
	"block.grindstone.use", "block.wooden_trapdoor.close", "block.wooden_trapdoor.open", "entity.wind_charge.wind_burst",
})
""" Sounds that stay where they are played: the game gives them a volume or a distance of their own, which REACH would distort. """


# Functions
def journey_sounds() -> list[tuple[int, str]]:
	""" Commands that play the sounds of the departure and of the return to the lobby, each with its tick. """
	return play_from_afar((*turn(1), *turn(LOBBY_TICK + 1), *open_face(LOBBY_TICK), *DEPARTURE_SONG, *END_SONG))


def world_sounds(rank: int) -> list[tuple[int, str]]:
	""" The same for a world, on ticks counted from the arrival on its map. Its last notes ring on the next one. """
	return play_from_afar((*turn(1), *open_face(0), *close_face(STAY_TICKS), *SCENES[rank].cues, *WORLD_SONGS[rank]))


def play_from_afar(cues: tuple[Cue, ...]) -> list[tuple[int, str]]:
	""" A sound stays where it is played, and the camera leaves for places thousands of blocks away.
	So each one comes from far above, at the distance that gives its volume, where the travels change nothing.
	"""
	return [
		(cue.tick, play("@s", cue.sound, cue.volume, cue.pitch) if cue.sound in ANCHORED else from_afar(cue))
		for cue in cues
	]


def from_afar(cue: Cue) -> str:
	distance: float = (1 - cue.volume) * REACH
	left: float = leftness(cue)
	place: str = f"^{round(distance * left)} ^{round(distance * sqrt(1 - left ** 2))} ^"
	return f"execute at @s run playsound {cue.sound} ambient @s {place} {REACH // 16} {cue.pitch}"


def leftness(cue: Cue) -> float:
	""" Side a sound comes from, 1 being the left ear. The piano spreads like its keyboard, from the low notes to the high ones. """
	return -0.4 * log2(cue.pitch) if cue.sound == "block.note_block.harp" else 0


def turn(tick: int) -> tuple[Cue, ...]:
	return (Cue(tick=tick, sound="block.barrel.open", volume=0.7, pitch=0.5),)


def open_face(cut: int) -> list[Cue]:
	""" A face turns over pixel by pixel, from the middle outwards. """
	return [
		Cue(tick=cut + tick, sound="block.wooden_trapdoor.open", pitch=pitch)
		for tick, pitch in ((11, 1), (13, 1.1), (15, 1.2), (17, 1.3), (19, 1.4), (21, 1.6))
	]


def close_face(cut: int) -> list[Cue]:
	return [
		Cue(tick=cut - LEAVE_TICKS + tick, sound="block.wooden_trapdoor.close", volume=0.8, pitch=pitch)
		for tick, pitch in ((0, 1.5), (2, 1.2), (4, 0.9))
	]

