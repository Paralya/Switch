""" Soundtrack of the ceremony: a note block score in D and the game's own sound effects, played tick by tick by the server. """
# Imports
from dataclasses import dataclass
from itertools import groupby

from stewbeet import Mem

from .definitions import BEAT_TICKS, CONVERGE_TICK, IMPACT_TICK, IMPLODE_TICK, LANDING_TICK, ORBIT_TICK, REVEAL_TICK

# Constants
INSTRUMENTS: dict[str, int] = {"didgeridoo": 42, "bass": 42, "harp": 66, "trumpet": 66, "bell": 90, "basedrum": 66, "snare": 66}
""" Key that each note block sound plays at pitch 1, counted in semitones with C4 at 60. A sound reaches one octave on each side of it. """

KEYS: dict[str, int] = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}

SILENCE_TICK: int = IMPLODE_TICK + 8
""" Every sound is cut here, until the impact. """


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


BEAM_NOTES: tuple[str, ...] = ("D6", "E6", "F#6", "G6", "A6", "B6", "C#7", "D7", "E7", "F#7")
""" One step of the scale of D major per level, played as its beams appear. """

SCORE: tuple[Part, ...] = (
	# D minor, one arpeggio per heartbeat
	*(Part(instrument="didgeridoo", volume=1, start=beat, step=1, notes="D2") for beat in BEAT_TICKS),
	Part(instrument="harp", volume=0.5, start=BEAT_TICKS[0], step=3, notes="D4 A4 D5"),
	Part(instrument="harp", volume=0.55, start=BEAT_TICKS[1], step=3, notes="D4 A4 F5"),
	Part(instrument="harp", volume=0.6, start=BEAT_TICKS[2], step=3, notes="Bb3 F4 Bb4 D5"),
	Part(instrument="harp", volume=0.65, start=BEAT_TICKS[3], step=3, notes="G4 Bb4 D5 F5"),
	Part(instrument="harp", volume=0.7, start=BEAT_TICKS[4], step=3, notes="A3 E4 A4 C#5 E5"),

	# Dm, Bb, Gm then A, faster and faster
	Part(instrument="harp", volume=0.7, start=ORBIT_TICK, step=4, notes="D4 F4 A4 D5 A4 Bb3 F4 Bb4 D5 Bb4 G4 Bb4 D5 F5 D5"),
	Part(instrument="harp", volume=0.9, start=ORBIT_TICK + 60, step=2, notes="A3 C#4 E4 A4 C#5 E5 A4 C#5 E5 F#5"),
	Part(instrument="bass", volume=1, start=ORBIT_TICK, step=10, notes="D2 D2 Bb1 Bb1 G1 G1 A1 A1"),
	Part(instrument="basedrum", volume=0.8, start=ORBIT_TICK, step=10, notes="F#3 F#3 F#3 F#3 F#3"),
	Part(instrument="basedrum", volume=1, start=CONVERGE_TICK, step=5, notes="F#3 F#3 F#3 F#3 F#3 F#3"),
	Part(instrument="snare", volume=0.5, start=IMPLODE_TICK - 16, step=2, notes="D4 D4 E4 E4 F4 F4 G4 A4"),

	# Bb, C and D major as the title lands, then G, A and D
	Part(instrument="trumpet", volume=0.45, start=LANDING_TICK - 12, step=6, notes="Bb3+D4+F4 C4+E4+G4"),
	Part(instrument="trumpet", volume=0.55, start=LANDING_TICK, step=16, notes="D4+F#4+A4+D5 D4+F#4+A4"),
	Part(instrument="trumpet", volume=0.45, start=LANDING_TICK + 19, step=3, notes="D4+F#4+A4 D4+F#4+A4"),
	Part(instrument="trumpet", volume=0.55, start=LANDING_TICK + 28, step=10, notes="G4+B4+D5 A4+C#5+E5 D4+F#4+A4+D5+F#5"),
	Part(instrument="bass", volume=1, start=LANDING_TICK - 12, step=6, notes="Bb1 C2 D2"),
	Part(instrument="bass", volume=1, start=LANDING_TICK + 28, step=10, notes="G1 A1 D2"),
	Part(instrument="basedrum", volume=1, start=LANDING_TICK, step=16, notes="F#3 F#3"),
	Part(instrument="basedrum", volume=1, start=LANDING_TICK + 28, step=10, notes="F#3 F#3 F#3"),
	Part(instrument="bell", volume=0.6, start=LANDING_TICK + 50, step=3, notes="D6 F#6 A6 D7 F#7 D7 A6 D7"),

	# The arpeggio of the first heartbeat again, now in D major
	Part(instrument="harp", volume=0.6, start=IMPACT_TICK + 100, step=4, notes="D4 A4 D5 F#5 A4 D5 F#5"),
	Part(instrument="harp", volume=0.5, start=IMPACT_TICK + 132, step=1, notes="D4 A4 D5 F#5"),
	Part(instrument="bass", volume=0.8, start=IMPACT_TICK + 100, step=32, notes="D2 D2"),
)

EFFECTS: tuple[Cue, ...] = (
	Cue(tick=REVEAL_TICK, sound="block.end_portal.spawn", volume=0.5, pitch=0.6),
	*(Cue(tick=beat, sound="entity.warden.heartbeat", pitch=0.8) for beat in BEAT_TICKS),
	*(Cue(tick=beat, sound="entity.breeze.wind_burst", volume=0.4, pitch=0.5) for beat in BEAT_TICKS),
	Cue(tick=BEAT_TICKS[1], sound="item.bundle.drop_contents", pitch=0.8),
	Cue(tick=ORBIT_TICK, sound="item.elytra.flying", volume=0.35, pitch=0.8),
	Cue(tick=CONVERGE_TICK, sound="block.portal.trigger", volume=0.5, pitch=1.3),
	Cue(tick=IMPLODE_TICK - 24, sound="entity.warden.sonic_charge"),
	Cue(tick=IMPLODE_TICK, sound="block.beacon.deactivate", pitch=0.5),
	Cue(tick=IMPACT_TICK, sound="entity.generic.explode", volume=0.7, pitch=0.5),
	Cue(tick=IMPACT_TICK, sound="item.trident.thunder", volume=0.7, pitch=0.8),
	Cue(tick=IMPACT_TICK, sound="item.totem.use", volume=0.6),
	Cue(tick=LANDING_TICK, sound="item.mace.smash_ground_heavy", pitch=0.7),
	Cue(tick=IMPACT_TICK + 92, sound="entity.player.levelup", volume=0.8),
)


# Functions
def soundtrack_events() -> list[tuple[int, str]]:
	""" Commands of each tick of the ceremony that plays a sound. """
	cues: list[Cue] = sorted([*EFFECTS, *(cue for part in SCORE for cue in part.cues())], key=lambda cue: cue.tick)
	return [
		*(
			(tick, "\n".join(play(cue.sound, cue.volume, cue.pitch) for cue in together))
			for tick, together in groupby(cues, key=lambda cue: cue.tick)
		),
		(SILENCE_TICK, f"stopsound @a[tag={Mem.ctx.project_id}.prestige.seated]"),
	]


def beam_sound(index: int) -> str:
	""" Command playing the note of a level, counted from 0. """
	return play("block.note_block.bell", 0.9, note_pitch("bell", BEAM_NOTES[index]))


def play(sound: str, volume: float, pitch: float) -> str:
	return f"execute as @a[tag={Mem.ctx.project_id}.prestige.seated] at @s run playsound {sound} ambient @s ~ ~ ~ {volume} {pitch}"


def note_pitch(instrument: str, note: str) -> float:
	""" Pitch of `/playsound` for a note such as "Bb3" or "F#5".

	>>> note_pitch("harp", "F#4"), note_pitch("bass", "F#1")
	(1.0, 0.5)
	"""
	key: int = 12 * (int(note[-1]) + 1) + KEYS[note[0]] + note.count("#") - note.count("b")
	pitch: float = 2 ** ((key - INSTRUMENTS[instrument]) / 12)
	assert 0.5 <= pitch <= 2, f"{instrument} cannot play {note}"
	return round(pitch, 4)

