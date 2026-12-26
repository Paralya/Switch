""" What a world of the cube shows: where its camera flies, and who plays there. """
# Imports
from collections.abc import Callable
from dataclasses import dataclass

from ...utils.score import Cue
from .curve import Key, Waypoint


# Classes
@dataclass(frozen=True)
class Act:
	""" Commands run as and at an actor, at a tick or on every tick up to `until`. """
	tick: int
	commands: str
	until: int = 0


@dataclass(frozen=True)
class Actor:
	""" An entity of a scene, summoned at tick 0. It leaves the stage after its last key. """
	path: tuple[Key, ...]
	nbt: str = ""
	acts: tuple[Act, ...] = ()
	entity: str = "mannequin"
	is_viewer: bool = False
	""" Whether it wears the skin of the player who watches. """


@dataclass(frozen=True)
class Prop:
	""" A piece of the set that the map does not have. It stands there from tick 0, until an act kills it or the last actor leaves. """
	x: float
	y: float
	z: float
	nbt: str
	entity: str = "block_display"
	light: int = 15
	""" From 0 to 15, whatever the light around it. """


@dataclass(frozen=True)
class Scene:
	""" One world, on ticks counted from the arrival of the camera.

	`welcome/scenes/<id>/start`, run as the player at tick 0, summons the actors, who play on their own and leave by themselves.
	"""
	id: str
	camera: tuple[Waypoint, ...]
	actors: Callable[[], tuple[Actor, ...]]
	center: tuple[int, int, int]
	""" The actors never go further than `STAGE_RADIUS` from it. """
	cues: tuple[Cue, ...] = ()
	""" Sounds the player hears. """
	chunks: str = ""
	""" Block coordinates `x1 z1 x2 z2` of the chunks to keep loaded while somebody is in the sequence, or an actor on stage. """
	props: tuple[Prop, ...] = ()

