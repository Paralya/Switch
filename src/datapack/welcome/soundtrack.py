""" Sounds of the cube, all of them from the game: its flight, its turns and its pixels. The scenes bring their own. """
# Imports
from math import log2, sqrt

from ..utils.score import Cue, play
from .definitions import CUT_TICKS, LEAVE_TICKS, PLACE_TICKS
from .scenes.main import SCENES
from .song import JOURNEY_SONG, WAITING_SONG

# Constants
CHOICE_CUES: tuple[Cue, ...] = (
	Cue(tick=7, sound="entity.breeze.inhale", pitch=0.8),
	*(Cue(tick=tick, sound="block.wooden_trapdoor.open", volume=0.7, pitch=1.4) for tick in PLACE_TICKS),
	*WAITING_SONG,
)

CLICK: Cue = Cue(tick=1, sound="block.wooden_button.click_on")
""" Answers the click. The journey plays it, and so does the choice when the departure has to wait. """

REACH: int = 1_600_000
""" Blocks from which a sound of the journey is heard. The game lowers it from its full volume to nothing along them. """
ANCHORED: frozenset[str] = frozenset({
	"block.grindstone.use", "block.wooden_button.click_on", "block.wooden_trapdoor.close", "block.wooden_trapdoor.open",
	"entity.wind_charge.wind_burst",
})
""" Sounds that stay where they are played: the game gives them a volume or a distance of their own, which REACH would distort. """


# Functions
def journey_sounds() -> list[tuple[int, str]]:
	""" Commands that play the sounds from the departure to the tutorial, each with its tick.

	A sound stays where it is played, and the camera leaves for places thousands of blocks away.
	So each one comes from far above, at the distance that gives its volume, where the travels change nothing.
	"""
	return [
		(cue.tick, play("@s", cue.sound, cue.volume, cue.pitch) if cue.sound in ANCHORED else from_afar(cue))
		for cue in journey_cues()
	]


def from_afar(cue: Cue) -> str:
	distance: float = (1 - cue.volume) * REACH
	left: float = leftness(cue)
	place: str = f"^{round(distance * left)} ^{round(distance * sqrt(1 - left ** 2))} ^"
	return f"execute at @s run playsound {cue.sound} ambient @s {place} {REACH // 16} {cue.pitch}"


def leftness(cue: Cue) -> float:
	""" Side a sound comes from, 1 being the left ear. The piano spreads like its keyboard, from the low notes to the high ones. """
	return -0.4 * log2(cue.pitch) if cue.sound == "block.note_block.harp" else 0


def journey_cues() -> list[Cue]:
	return [
		CLICK,
		*turn(1),
		*(cue for cut in CUT_TICKS for cue in (*turn(cut + 1), *open_face(cut))),
		*(cue for cut in CUT_TICKS[1:] for cue in close_face(cut)),
		*(
			Cue(tick=cut + cue.tick, sound=cue.sound, volume=cue.volume, pitch=cue.pitch)
			for cut, scene in zip(CUT_TICKS, SCENES, strict=False) for cue in scene.cues
		),
		*JOURNEY_SONG,
	]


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

