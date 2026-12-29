""" Soundtrack of the ceremony: a note block score in D and the game's own sound effects, played tick by tick by the server. """
# Imports
from stewbeet import Mem

from ..utils.score import Cue, Part, note_pitch, play, score_events
from .definitions import (
	BEAT_TICKS,
	BONUS_TICK,
	CODA_RANK,
	CODA_TICK,
	CONVERGE_TICK,
	IMPACT_TICK,
	IMPLODE_TICK,
	LANDING_TICK,
	ORBIT_TICK,
	REVEAL_TICK,
)

# Constants
SILENCE_TICK: int = IMPLODE_TICK + 8
""" Every sound is cut here, until the impact. """

BEAM_NOTES: tuple[str, ...] = ("D6", "E6", "F#6", "G6", "A6", "B6", "C#7", "D7", "E7", "F#7")
""" One step of the scale of D major per level, played as its beams appear. """

SCORE: tuple[Part, ...] = (
	# D minor, one arpeggio per heartbeat
	*(Part(instrument="didgeridoo", volume=1, start=beat, step=1, notes="D2") for beat in BEAT_TICKS),
	Part(instrument="harp", volume=0.5, start=BEAT_TICKS[0], step=3, notes="D4 A4 D5 F5"),
	Part(instrument="harp", volume=0.57, start=BEAT_TICKS[1], step=3, notes="Bb3 F4 Bb4 D5"),
	Part(instrument="harp", volume=0.64, start=BEAT_TICKS[2], step=3, notes="G4 Bb4 D5 F5"),
	Part(instrument="harp", volume=0.7, start=BEAT_TICKS[3], step=3, notes="A3 E4 A4 C#5 E5"),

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
	Part(instrument="bell", volume=0.6, start=CODA_TICK, step=3, notes="D6 F#6 A6 D7 F#7 D7 A6 D7"),

	# The arpeggio of the first heartbeat again, now in D major
	Part(instrument="harp", volume=0.6, start=CODA_TICK + 26, step=4, notes="D4 A4 D5 F#5 A4 D5 F#5"),
	Part(instrument="harp", volume=0.5, start=CODA_TICK + 58, step=1, notes="D4 A4 D5 F#5"),
	Part(instrument="bass", volume=0.8, start=CODA_TICK + 26, step=32, notes="D2 D2"),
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
	Cue(tick=IMPACT_TICK, sound="item.trident.thunder", volume=0.7, pitch=0.8),
	Cue(tick=IMPACT_TICK, sound="item.totem.use", volume=0.6),
	Cue(tick=LANDING_TICK, sound="item.mace.smash_ground_heavy", pitch=0.7),
	Cue(tick=BONUS_TICK, sound="entity.player.levelup", volume=0.8),
)


# Functions
def soundtrack_events() -> list[tuple[int, str]]:
	""" Commands of each tick of the ceremony that plays a sound. Only the levels that have a coda hear it. """
	ns: str = Mem.ctx.project_id
	impact = Cue(tick=IMPACT_TICK, sound=f"{ns}:explosion", volume=0.7, pitch=0.5)
	coda: str = f"execute if score #level {ns}.data matches {CODA_RANK}.. run "
	return [
		*(
			(tick, sounds if tick < CODA_TICK else "\n".join(coda + sound for sound in sounds.splitlines()))
			for tick, sounds in score_events(listeners(), [*EFFECTS, impact, *(cue for part in SCORE for cue in part.cues())])
		),
		(SILENCE_TICK, f"stopsound {listeners()}"),
	]


def cue_events(*cues: Cue) -> list[tuple[int, str]]:
	""" Tick and command of each sound an opening adds to the soundtrack. """
	return [(cue.tick, play(listeners(), cue.sound, cue.volume, cue.pitch)) for cue in cues]


def beam_sound(index: int) -> str:
	""" Command playing the note of a level, counted from 0. """
	return play(listeners(), "block.note_block.bell", 0.9, note_pitch("bell", BEAM_NOTES[index]))


def listeners() -> str:
	return f"@a[tag={Mem.ctx.project_id}.prestige.seated]"

