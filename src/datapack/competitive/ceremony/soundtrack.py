""" Soundtrack of the ceremony: E minor under the ice, then a fanfare in C, D and E major for the third, the second and the first group. """
# Imports
from stewbeet import Mem

from ...utils.score import Cue, Part, score_events
from .definitions import CRACK_DELAYS, OPENING_END, PARTY_DELAY, REVEAL_TICK, Act, Show
from .waves import WAVES

# Constants
SILENCE_TICKS: int = 14
""" Before the last burst, every sound is cut for this long. """

COUNT_TICKS: int = 4

CLIMB_NOTES: tuple[str, ...] = (
	"E4 G4 B4 E5 C4 E4 G4 C5 A3 C4 E4 A4 B3 D#4 F#4 B4 E4 G4 B4 E5 C4 E4 A4 C5 B3 D#4 F#4 B4",
	"E4 G4 B4 G4 A3 C4 E4 C4 D4 F#4 A4 F#4 B3 D#4 F#4",
	"E4 G4 B4 G4 C4 E4 G4 E4 A3 C4 E4 C4 G3 B3 D4 G4",
)
CLIMB_BASS: tuple[str, ...] = ("E2 E2 C2 C2 A1 A1 B1 B1 E2 E2 C2 A1 B1 B1", "E2 E2 A1 A1 D2 D2 B1 B1", "E2 E2 C2 C2 A1 A1 G1 G1")
FANFARES: tuple[str, ...] = ("E4+G#4+B4+E5", "D4+F#4+A4+D5", "C4+E4+G4+C5")
ROOTS: tuple[str, ...] = ("E2", "D2", "C2")
TWINKLES: tuple[str, ...] = ("E6 G#6 B6 E7 B6 G#6 E6", "D6 F#6 A6 D7", "C6 E6 G6 C7")
""" What the row of a group plays: while its columns climb, then as its ice breaks. """


# Functions
def soundtrack_events(show: Show, listeners: str) -> list[tuple[int, str]]:
	""" Commands of each tick of a show that plays a sound. """
	cues: list[Cue] = [
		Cue(tick=REVEAL_TICK, sound="item.elytra.flying", volume=0.18, pitch=0.5),
		Cue(tick=REVEAL_TICK + 2, sound="block.amethyst_block.resonate", volume=1, pitch=0.6),
		Cue(tick=REVEAL_TICK + 44, sound="block.amethyst_block.resonate", volume=1, pitch=0.5),
		*Part(instrument="chime", volume=0.5, start=REVEAL_TICK + 6, step=7, notes="E6 B6 G6 . F#6 B6 E6 . C6 G6").cues(),
		*Part(instrument="didgeridoo", volume=0.8, start=REVEAL_TICK + 6, step=28, notes="E2 C2 B1").cues(),
	]
	assert cues[-1].tick < OPENING_END
	for act in show.acts:
		cues += [*climb_cues(act), *burst_cues(act)]
	cues += victory_cues(show.acts[-1])
	return [*score_events(listeners, cues), (show.acts[-1].burst - SILENCE_TICKS, f"stopsound {listeners}")]


def climb_cues(act: Act) -> list[Cue]:
	""" The columns rise, the points tick faster and higher, then the ice creaks. """
	step: int = 5 if act.row else 4
	ticks: range = range(act.start, act.stop, COUNT_TICKS)
	return [
		Cue(tick=act.start, sound="item.trident.riptide_2", volume=0.35, pitch=0.6),
		Cue(tick=act.start, sound="block.end_portal_frame.fill", volume=1, pitch=0.5),
		*Part(instrument="harp", volume=0.4, start=act.start, step=step, notes=trimmed(CLIMB_NOTES[act.row], act.climb // step)).cues(),
		*Part(instrument="bass", volume=0.6, start=act.start, step=2 * step, notes=trimmed(CLIMB_BASS[act.row], act.climb // (2 * step))).cues(),
		*Part(instrument="basedrum", volume=0.45, start=act.start, step=2 * step, notes=" ".join(["F#3"] * (act.climb // (2 * step)))).cues(),
		*Part(instrument="snare", volume=0.25, start=act.stop - 14, step=2, notes="D4 D4 E4 E4 F4 F4 G4").cues(),
		*(
			Cue(tick=tick, sound="block.note_block.hat", volume=0.3, pitch=round(0.8 + 1.1 * (tick - act.start) / act.climb, 3))
			for tick in ticks
		),
		Cue(tick=act.stop, sound="block.heavy_core.place", volume=0.8, pitch=0.5),
		Cue(tick=act.stop, sound="block.anvil.land", volume=0.28, pitch=0.5),
		Cue(tick=act.stop + 1, sound="block.beacon.power_select", volume=0.35, pitch=0.8),
		*(Cue(tick=act.stop + delay, sound="block.amethyst_cluster.place", volume=0.8, pitch=0.6) for delay in CRACK_DELAYS),
		*(Cue(tick=act.stop + delay, sound="entity.turtle.egg_crack", volume=1, pitch=pitch) for delay, pitch in zip(CRACK_DELAYS, (0.5, 0.6, 0.75), strict=True)),
	]


def burst_cues(act: Act) -> list[Cue]:
	return [
		Cue(tick=act.burst, sound="block.glass.break", volume=0.45, pitch=0.6),
		Cue(tick=act.burst, sound="block.glass.break", volume=0.3),
		Cue(tick=act.burst, sound="block.amethyst_cluster.break", volume=0.35, pitch=0.7),
		Cue(tick=act.burst, sound=f"{Mem.ctx.project_id}:explosion", volume=0.2, pitch=1.2),
		*Part(instrument="trumpet", volume=0.21, start=act.burst, step=3, notes=f"{FANFARES[act.row]} . . {FANFARES[act.row]} {FANFARES[act.row]}").cues(),
		*Part(instrument="bass", volume=0.45, start=act.burst, step=9, notes=f"{ROOTS[act.row]} {ROOTS[act.row]} {ROOTS[act.row]}").cues(),
		*Part(instrument="bell", volume=0.5, start=act.burst + 14, step=3, notes=TWINKLES[act.row]).cues(),
	]


def victory_cues(act: Act) -> list[Cue]:
	""" What only the winners get: the thunder, A, B and E major over a rolling harp, then the waves and the cheers of the crowd. """
	song: int = act.burst + 20
	party: int = act.burst + PARTY_DELAY
	return [
		Cue(tick=act.burst, sound="item.trident.thunder", volume=0.3, pitch=0.8),
		Cue(tick=act.burst, sound="item.totem.use", volume=0.35),
		Cue(tick=act.burst + 2, sound="ui.toast.challenge_complete", volume=0.5),
		*(Cue(tick=party + delay, sound="item.trident.riptide_1", volume=0.2, pitch=0.9) for delay in WAVES),
		*(Cue(tick=party + delay, sound="entity.villager.celebrate", volume=0.35, pitch=pitch) for delay, pitch in ((2, 1.1), (7, 0.9), (19, 1.25), (33, 1), (46, 1.15))),
		*Part(instrument="trumpet", volume=0.17, start=song, step=20, notes="A3+C#4+E4+A4 B3+D#4+F#4+B4 C#4+E4+G#4+C#5 A3+C#4+E4+A4 B3+D#4+F#4+B4 E4+G#4+B4+E5").cues(),
		*Part(instrument="bass", volume=0.5, start=song, step=10, notes="A1 A1 B1 B1 C#2 C#2 A1 A1 B1 B1 E2 E2").cues(),
		*Part(instrument="basedrum", volume=0.4, start=song, step=10, notes=" ".join(["F#3"] * 11)).cues(),
		*Part(
			instrument="harp", volume=0.35, start=song, step=5,
			notes="A4 C#5 E5 C#5 B4 D#5 F#5 D#5 C#5 E5 G#4 E5 A4 C#5 E5 C#5 B4 D#5 F#5 D#5 E4 G#4 B4 E5",
		).cues(),
	]


def trimmed(notes: str, count: int) -> str:
	return " ".join(notes.split()[:count])

