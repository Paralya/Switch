""" Scores for the note blocks and the sounds of the game, played tick by tick by the server along a timeline. """
# Imports
from dataclasses import dataclass
from itertools import groupby

from stewbeet import write_function

# Constants
INSTRUMENTS: dict[str, int] = {
	"didgeridoo": 42, "bass": 42, "harp": 66, "pling": 66, "iron_xylophone": 66, "trumpet": 66, "bell": 90, "chime": 90, "basedrum": 66, "snare": 66,
}
""" Key that each note block sound plays at pitch 1, counted in semitones with C4 at 60. A sound reaches one octave on each side of it. """

KEYS: dict[str, int] = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}


# Classes
@dataclass(frozen=True)
class Cue:
	tick: int
	sound: str
	volume: float = 1
	pitch: float = 1


@dataclass(frozen=True)
class Part:
	""" Notes of one instrument, `step` ticks apart. `+` stacks a chord and `.` is a rest. """
	instrument: str
	volume: float
	start: int
	step: int
	notes: str

	def cues(self) -> list[Cue]:
		return [
			Cue(tick=self.start + self.step * index, sound=f"block.note_block.{self.instrument}", volume=self.volume, pitch=note_pitch(self.instrument, note))
			for index, chord in enumerate(self.notes.split()) if chord != "."
			for note in chord.split("+")
		]


# Functions
def write_cues(path: str, listeners: str, cues: list[Cue]) -> None:
	""" Write `<path>`, which plays the cues of tick 0 and schedules the later ones. No `@s` in the listeners: a scheduled function has no player. """
	for tick, commands in score_events(listeners, cues):
		if tick:
			write_function(f"{path}/{tick}", commands)
		write_function(path, f"schedule function {path}/{tick} {tick}t" if tick else commands)


def score_events(listeners: str, cues: list[Cue]) -> list[tuple[int, str]]:
	""" Commands of each tick that plays a sound to a selector. """
	return [
		(tick, "\n".join(play(listeners, cue.sound, cue.volume, cue.pitch) for cue in together))
		for tick, together in groupby(sorted(cues, key=lambda cue: cue.tick), key=lambda cue: cue.tick)
	]


def play(listeners: str, sound: str, volume: float, pitch: float) -> str:
	return f"execute as {listeners} at @s run playsound {sound} ambient @s ~ ~ ~ {volume} {pitch}"


def note_pitch(instrument: str, note: str) -> float:
	""" Pitch of `/playsound` for a note such as "Bb3" or "F#5".

	>>> note_pitch("harp", "F#4"), note_pitch("bass", "F#1")
	(1.0, 0.5)
	"""
	key: int = 12 * (int(note[-1]) + 1) + KEYS[note[0]] + note.count("#") - note.count("b")
	pitch: float = 2 ** ((key - INSTRUMENTS[instrument]) / 12)
	assert 0.5 <= pitch <= 2, f"{instrument} cannot play {note}"
	return round(pitch, 4)

