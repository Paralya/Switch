""" Song of the first login, for the five sounds of the first note block: piano, bass and drums.

Each world has four bars of four beats, and its fourth bar covers the turn of the cube. The song is in A minor, and ends in A major.
A player can start with any of the worlds, so the bars of each one lead to those of the next, and to the end.
"""
# Imports
from ..utils.score import Cue, Part
from .definitions import BEAT_TICKS, CLICK_TICKS, GROW_TICK, HIT_TICK, LAND_TICKS, LETTER_TICKS, OPEN_TICK, PLACE_TICKS, WELCOME_TICK

# Constants
BAR: int = 4 * BEAT_TICKS
SWING: int = (BEAT_TICKS + 1) // 2
""" Ticks from a beat to its second eighth note. A beat has an odd number of ticks, so the first half is the longer one. """
SOFT: float = 0.8
""" Volume of the second eighth notes, next to those on the beat. """

DRUMS: dict[str, float] = {"basedrum": 0.42, "snare": 0.4, "hat": 0.24}
""" Volume of a hit. """

CHORDS: dict[str, tuple[str, str, str]] = {
	"Am": ("A3", "C4", "E4"),
	"A": ("A3", "C#4", "E4"),
	"C": ("G3", "C4", "E4"),
	"D": ("A3", "D4", "F#4"),
	"Dm": ("A3", "D4", "F4"),
	"E": ("G#3", "B3", "E4"),
	"Em": ("G3", "B3", "E4"),
	"F": ("A3", "C4", "F4"),
	"G": ("G3", "B3", "D4"),
}


# Functions
def bar(number: int) -> int:
	""" Tick of a bar from the arrival on a map, 0 being the landing. """
	return LAND_TICKS + number * BAR


def swung(instrument: str, volume: float, start: int, notes: str) -> list[Cue]:
	""" Eight notes a bar. """
	eighths: list[str] = notes.split()
	return [
		*Part(instrument=instrument, volume=volume, start=start, step=BEAT_TICKS, notes=" ".join(eighths[::2])).cues(),
		*Part(instrument=instrument, volume=round(volume * SOFT, 3), start=start + SWING, step=BEAT_TICKS, notes=" ".join(eighths[1::2])).cues(),
	]


def lead(volume: float, start: int, notes: str) -> list[Cue]:
	""" A melody on the piano, whose notes die fast: two quieter repeats make them last. """
	return [
		cue
		for delay, share in ((0, 1), (BEAT_TICKS + SWING, 0.28), (3 * BEAT_TICKS, 0.12))
		for cue in swung("harp", round(volume * share, 3), start + delay, notes)
	]


def comp(volume: float, start: int, chords: str, pattern: str) -> list[Cue]:
	""" One chord a bar on the piano. In the pattern, 0 is its lowest note, 2 its highest, and `*` all of them. """
	return swung("harp", volume, start, " ".join(
		"+".join(CHORDS[chord]) if step == "*" else step if step == "." else CHORDS[chord][int(step)]
		for chord in chords.split() for step in pattern.split()
	))


def bassline(volume: float, start: int, roots: str, pattern: str) -> list[Cue]:
	""" One root a bar. In the pattern, `r` is the root and `o` its octave above. """
	return swung("bass", volume, start, " ".join(
		{"r": root, "o": f"{root[:-1]}{int(root[-1]) + 1}"}.get(step, step) for root in roots.split() for step in pattern.split()
	))


def drum(instrument: str, start: int, pattern: str) -> list[Cue]:
	""" Eight steps a bar, `x` being a hit and `o` a light one. """
	return [
		Cue(
			tick=start + step // 2 * BEAT_TICKS + step % 2 * SWING, sound=f"block.note_block.{instrument}",
			volume=round(DRUMS[instrument] * (1 if hit == "x" else 0.45), 3),
		)
		for step, hit in enumerate(pattern.split()) if hit != "."
	]


# The loop starts past the message of the chat
WAITING_LOOP: tuple[int, int] = (HIT_TICK + 9 * BAR, HIT_TICK + 17 * BAR)
""" Ticks of the choice between which it starts again, until the player clicks. """
WAITING_SONG: tuple[Cue, ...] = tuple(
	cue for cue in (
		*swung("harp", 0.42, HIT_TICK - 2 * BAR, "A3 . . . E4 . . .   A3 . E4 . . . . ."),
		*swung("bass", 0.22, HIT_TICK - BAR, "A1"),
		*(cue for tick, note in zip(PLACE_TICKS, ("E5", "D5", "C5", "A4"), strict=True) for cue in lead(0.6, tick, note)),
		*comp(0.42, HIT_TICK, "Am F C G Am F Dm E " * 3, "0 . 2 . 1 . 2 ."),
		*bassline(0.22, HIT_TICK, "A1 F2 C2 G1 A1 F2 D2 E2 " * 3, "r . . . . . . ."),
		*lead(0.5, HIT_TICK + 8 * BAR, """
			E5 . . D5 . C5 A4 .   . . . . . . . .   E5 . . D5 . C5 G4 .   . . . . . . . .
			E5 . . D5 . C5 A4 .   . . . . . . . .   F5 . . E5 . D5 A4 .   . . . . . . . .
		""" * 2),
	) if cue.tick < WAITING_LOOP[1]
)

DEPARTURE_SONG: tuple[Cue, ...] = (
	*swung("harp", 0.6, 1, "G#3+B3+E4"),
	*drum("basedrum", 1, "x"),
	*lead(0.8, CLICK_TICKS + bar(-1), "E4 . G#4 . B4 . D5 ."),
	*drum("snare", CLICK_TICKS + bar(-1), ". . . . o . x x"),
)

WORLD_SONGS: tuple[tuple[Cue, ...], ...] = (
	# Bombardement: the theme
	(
		*lead(0.9, bar(0), "E5 . . D5 . C5 A4 .   C5 . . A4 . F4 A4 .   E5 . . D5 . C5 G4 .   A4 . C5 . F5 . E5 ."),
		*comp(0.34, bar(0), "Am F C F", "0 2 1 2 0 2 1 2"),
		*bassline(0.36, bar(0), "A1 F2 C2 F2", "r . . r . r o ."),
		*drum("basedrum", bar(0), "x . . x . x . . " * 4),
		*drum("snare", bar(0), ". . . . x . . . " * 3 + ". . . . x . o o"),
		*drum("hat", bar(0), "x o x o x o x o " * 4),
	),
	# Spleef: the theme goes on
	(
		*lead(0.9, bar(0), "D5 . . B4 . D5 G4 .   E5 . . B4 . G4 B4 .   F5 . . E5 . D5 A4 .   B4 . G#4 . B4 . E5 ."),
		*comp(0.34, bar(0), "G Em Dm E", "2 1 0 1 2 1 0 1"),
		*bassline(0.36, bar(0), "G1 E2 D2 E2", "r . . r . r o ."),
		*drum("basedrum", bar(0), "x . . x . x . . " * 3 + "x . . x x . x ."),
		*drum("snare", bar(0), ". x . . . x . . " * 3 + ". x . x . x x ."),
		*drum("hat", bar(0), "x o x o x o x o " * 4),
	),
	# Guy Shooter: everything climbs, one step a bar
	(
		*lead(0.9, bar(0), "A4 . B4 C5 . . A4 .   B4 . C5 D5 . . B4 .   C5 . D5 E5 . . C5 .   D5 . F#5 . E5 . B4 ."),
		*comp(0.34, bar(0), "Am G C", "0 1 2 1 0 1 2 1"),
		*swung("harp", 0.34, bar(3), "A3 D4 F#4 D4 G#3 B3 E4 B3"),
		*swung("bass", 0.36, bar(0), "A1 . . A1 . A1 A2 .   B1 . . B1 . B1 B2 .   C2 . . C2 . C2 C3 .   D2 . . D2 E2 . E2 ."),
		*drum("basedrum", bar(0), "x . . x . x . . " * 3 + "x . . . x . . ."),
		*drum("snare", bar(0), ". . x . . . x . " * 3 + "x . x . x . . ."),
		*drum("hat", bar(0), "x o x o x o x o " * 3 + "x o x o x . . ."),
	),
	# Traitors Game: the theme on tiptoe, a bar of silence for the finger on the mouth, then a chase that stops dead
	(
		*swung("harp", 0.7, bar(0), "E4 . . D4 . C4 A3 ."),
		*swung("bass", 0.4, bar(0), "A2 . . . G#2 . . ."),
		*drum("hat", bar(0), "x . x . x . x ."),
		*swung("harp", 0.7, bar(2), "G#3+B3+D4 E4 F4 G#4 . . . .   F#3 . A3 . C4 . E4 ."),
		*swung("bass", 0.4, bar(2), "E2 E2 E2 E2 . . . .   F#2 . . . F#2 . F#2 ."),
		*drum("basedrum", bar(2), "x . x ."),
		*drum("hat", bar(2), "x o x o . . . .   x o x o x o x o"),
		*drum("snare", bar(2), "o o x x . . . .   . . . . o . x x"),
	),
	# Pillars of Fortune: the theme in brighter chords, cut by the burst, a scale that falls with the player, then the splash in C major
	(
		*lead(0.9, bar(0), "E5 . . D5 . C5"),
		*swung("harp", 0.38, bar(0), "A3 C4 F4 C4 A3 C4"),
		*swung("harp", 0.8, bar(0), ". . . . . . A3+C4+F4+A4"),
		*swung("bass", 0.4, bar(0), "F2 . . . F2 . G1"),
		*drum("basedrum", bar(0), "x . . x . x x"),
		*drum("snare", bar(0), ". . . . o . x"),
		*drum("hat", bar(0), "x o x o x o x"),
		*swung("harp", 0.55, bar(0), ". . . . . . . D5   C5 B4 A4 G4"),
		*swung("harp", 0.85, bar(1), ". . . . F4 E4 D4 B3"),
		*drum("snare", bar(1), ". . . . . o o x"),
		*swung("harp", 0.8, bar(2), "G3+C4+E4+C5"),
		*lead(0.9, bar(2), ". . E5 . . D5 C5 .   C5 . D5 . E5 . . ."),
		*comp(0.38, bar(2), "C Am", ". 1 2 1 0 1 2 1"),
		*bassline(0.36, bar(2), "C2 A1", "r . . . r . o ."),
		*drum("basedrum", bar(2), "x . . . . x . .   x . . x . x x ."),
		*drum("snare", bar(2), "x . . . x . . .   . . . . x . x x"),
		*drum("hat", bar(2), "x . x o x . x o " * 2),
	),
	# Infected: the maqsum, the rhythm of Egypt, under its scale. It holds its breath while the friend turns, and strikes with them
	(
		*lead(0.9, bar(0), "E5 . F5 E5 . D5 C5 .   C5 . D5 C5 . . . .   B4 . C5 B4 . A4 G#4 .   E4 . G#4 . B4 . D5 ."),
		*comp(0.34, bar(0), "E", "* . . * . . * ."),
		*swung("harp", 0.6, bar(1), "A3+C4+F4 . . . E4 F4 E4 F4"),
		*swung("harp", 0.7, bar(2), "G#3+D4+F4"),
		*comp(0.34, bar(2), "E E", ". . . * . . * ."),
		*swung("bass", 0.4, bar(0), "E2 E2 . E2 E2 . E3 .   F2 F2 . F2 . . . .   E2 E2 . E2 E2 . E3 .   E2 E2 . E2 E2 . E3 ."),
		*drum("basedrum", bar(0), "x . . . x . . .   x . . . x . x .   x . . . x . x .   x . x . x . x ."),
		*drum("snare", bar(0), ". x . x . . x .   x x . x . . . .   x x . x . . x .   o o o o x x x x"),
		*drum("hat", bar(0), "x o x o x o x o   x o x o . . . .   x o x o x o x o   x o x o x o x o"),
	),
)
""" Bars of each world, in the order of the faces of the cube. """

END_SONG: tuple[Cue, ...] = (
	# The letters open on the lobby, a note for each, and the theme comes back in A major with the welcome
	*(cue for tick, note in zip(LETTER_TICKS, ("A3", "C#4", "E4", "A4", "C#5", "E5"), strict=True) for cue in lead(0.9, tick, note)),
	*lead(0.9, GROW_TICK, "F#5 . . E5 . D5 B4 ."),
	*swung("harp", 0.34, GROW_TICK, "A3 D4 F#4 D4 G#3 B3 E4 B3"),
	*lead(0.9, WELCOME_TICK, "E5 . . D5 . C#5 A4 ."),
	*comp(0.34, WELCOME_TICK, "A", "0 1 2 1 0 1 2 1"),
	*swung("bass", 0.36, OPEN_TICK, "A1 . . . . . . .   D2 . . . E2 . E2 .   A1 . . . A1 . . .   A1 . . . . . . ."),
	*drum("basedrum", OPEN_TICK, "x . . . . . . .   x . . . x . x .   x . . . . . . ."),
	*drum("hat", GROW_TICK, "x . x . x . x .   x . x . x . x ."),
	*swung("harp", 0.7, WELCOME_TICK + BAR, "A3 . E4 . A4+C#5+E5"),
)

