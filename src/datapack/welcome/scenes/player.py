""" Players who play a scene without anybody at the keyboard.

A script says where they go and what they look at. Their hands do the rest: they press the keys that lead there and turn the mouse
in flicks that land a little off, and the physics of the game gives the positions.
"""
# Imports
from cmath import phase, rect
from collections.abc import Mapping
from dataclasses import dataclass, field
from itertools import pairwise
from math import atan2, cos, degrees, dist, hypot, log2, pi, radians, sin
from random import Random

from .curve import Key
from .physics import Block, Body, Box, Ground
from .scene import Act

# Constants
Place = tuple[float, float, float]

AHEAD: str = "ahead"
""" What somebody looks at who only watches where they run. """
CHEST: float = 1.1
""" Height at which they look at another player. """
REACH: float = 4.5
""" How far a player breaks a block, from their eyes. """
NEAR: float = 0.8
""" How close they pass by a place they go to. """
LAG: int = 3
""" Ticks after which a player sees what another one does. """
FLICK: float = 7
""" Degrees from which the hand jumps to its target instead of following it. """
TAP: int = 3
""" Ticks a tapped key stays down. """


# Classes
@dataclass(frozen=True)
class Move:
	""" What a player starts to do at a tick. What it does not say goes on as before. """
	tick: int
	to: tuple[Place, ...] | None = None
	""" Where their feet go, one place after the other. The keys come from there, and from where they look. """
	at: str | Place | None = None
	""" The player, by name, or the place they look at, or `AHEAD`. With `attack` held, they dig the blocks around it. """
	keys: str | None = None
	""" Keys of the game they hold: forward back left right jump sneak sprint attack use. """


@dataclass(frozen=True)
class Blow:
	""" What throws a player away from a place. They fly on their own from there, and steer in the air. """
	tick: int
	source: Place
	power: float = 0.4
	""" Blocks per tick: 0.4 for a fist, 0.7 from somebody who sprints, 1 for the arrow of a Punch I bow. """
	rise: float = 0.4


@dataclass(frozen=True)
class Floor:
	""" What flies and sounds under the feet of the players: a block, and the name of its kind in the sounds of the game. """
	block: str
	sound: str


@dataclass(frozen=True)
class Script:
	""" The part of a player in a scene. They jump by themselves over a hole that they run to. """
	start: Key
	moves: tuple[Move, ...]
	jumps: tuple[int, ...] = ()
	""" Ticks at which they tap the space bar. """
	blows: tuple[Blow, ...] = ()
	speed: float = 1
	""" Factor of an effect such as Speed on their strides. """
	floor: Floor | None = None
	""" What they walk on, when the others walk on something else. """


@dataclass(frozen=True)
class Take:
	""" What a player did, one key per tick. """
	path: tuple[Key, ...]
	acts: tuple[Act, ...]
	""" Their arm, their pose, their footsteps and the dust of their sprint. """
	broken: tuple[tuple[int, Block], ...]
	""" Tick and place of each block they broke. """


# Every tick turns it
@dataclass
class View:
	""" Where a player looks, moved by a hand on a mouse. """
	yaw: float
	pitch: float
	chance: Random
	gesture: list[tuple[float, float]] = field(default_factory=list[tuple[float, float]])
	""" What is left of the movement of the hand, tick by tick: nobody corrects it before its end. """
	drift: complex = 0
	""" How far the eyes wander from what they look at, yaw then pitch. """

	def turn(self, wanted: tuple[float, float], sway: float) -> None:
		""" One tick of the hand, towards a yaw and a pitch.

		Args:
			sway: Degrees the eyes wander by at each tick.
		"""
		self.drift = 0.9 * self.drift + complex(self.chance.gauss(0, sway), self.chance.gauss(0, sway / 2))
		if not self.gesture:
			yaw, pitch = self.gap(wanted)
			yaw, pitch = yaw + self.drift.real, pitch + self.drift.imag
			self.gesture = self.flick(yaw, pitch) if hypot(yaw, pitch) > FLICK else [(0.4 * yaw, 0.4 * pitch)]
		yaw, pitch = self.gesture.pop(0)
		self.yaw += yaw
		self.pitch = min(max(self.pitch + pitch, -90), 90)

	def gap(self, wanted: tuple[float, float]) -> tuple[float, float]:
		return (wanted[0] - self.yaw + 180) % 360 - 180, wanted[1] - self.pitch

	def flick(self, yaw: float, pitch: float) -> list[tuple[float, float]]:
		""" A quick gesture that starts and stops smoothly, longer for a wide turn (Fitts), and lands near its target. """
		length: int = round(1.5 + 1.1 * log2(1 + hypot(yaw, pitch) / 10))
		aim: float = self.chance.gauss(0.97, 0.05)
		# A wrist turns along an arc, not along a line
		arc: float = self.chance.gauss(0, 0.05) * yaw
		parts: list[float] = [part ** 3 * (10 - 15 * part + 6 * part * part) for part in (tick / length for tick in range(length + 1))]
		return [
			(aim * yaw * (after - before), aim * pitch * (after - before) + arc * (sin(pi * after) - sin(pi * before)))
			for before, after in pairwise(parts)
		] + [(0, 0)]


# Every tick moves it
@dataclass
class Player:
	""" Somebody who plays their script. """
	script: Script
	floor: Floor
	body: Body
	view: View
	path: list[Key]
	wanted: tuple[float, float]
	""" Yaw and pitch their eyes ask for. """
	route: list[Place] = field(default_factory=list[Place])
	""" Places they still have to go through. """
	at: str | Place = AHEAD
	held: set[str] = field(default_factory=set[str])
	keys: set[str] = field(default_factory=set[str])
	""" Keys the script holds, and all those that were down at the last tick. """
	strides: float = 0
	next_step: int = 1
	""" Length of their run so far as the game counts it, and the one at which their foot sounds next. """
	shown: dict[str, list[tuple[int, int]]] = field(default_factory=dict[str, list[tuple[int, int]]])
	""" First and last tick of each time some commands run. """
	broken: list[tuple[int, Block]] = field(default_factory=list[tuple[int, Block]])

	def play(self, tick: int, players: Mapping[str, Player], ground: Ground) -> None:
		""" Go from a tick to the next one. """
		for move in self.script.moves:
			if move.tick == tick:
				self.start(move)
		for blow in self.script.blows:
			if blow.tick == tick:
				self.body.run = rect(blow.power, phase(self.body.spot - complex(blow.source[0], blow.source[2])))
				self.body.rise = blow.rise

		self.wanted = self.watch(players, ground)
		self.view.turn(self.wanted, sway=0.9 if self.at == AHEAD else 0.4)
		self.body.yaw = self.view.yaw

		was_sneaking, spot = self.body.is_sneaking, self.body.spot
		self.keys = self.held | self.steer() | self.leap(tick, ground)
		if "attack" in self.keys:
			self.dig(tick + 1, ground)
		self.body.tick(self.keys, ground)

		self.path.append(Key(tick + 1, self.body.x, self.body.y, self.body.z, self.view.yaw, self.view.pitch))
		self.stride(tick + 1, abs(self.body.spot - spot))
		if self.body.is_sneaking != was_sneaking:
			self.show(tick + 1, f'data modify entity @s pose set value "{"crouching" if self.body.is_sneaking else "standing"}"')

	def take(self) -> Take:
		return Take(
			path=tuple(self.path), broken=tuple(self.broken),
			acts=tuple(Act(start, commands, until=end) for commands, spans in self.shown.items() for start, end in spans),
		)

	def start(self, move: Move) -> None:
		self.route = list(move.to) if move.to is not None else self.route
		self.at = move.at if move.at is not None else self.at
		self.held = set(move.keys.split()) if move.keys is not None else self.held

	def watch(self, players: Mapping[str, Player], ground: Ground) -> tuple[float, float]:
		""" The rotation that shows what they look at. """
		if self.at == AHEAD:
			way: complex = self.ahead(4) - self.body.spot
			if abs(way) < 2:
				return self.wanted
			slope: float = degrees(atan2(self.route[0][1] - self.body.y, abs(self.to_next)))
			return degrees(phase(-1j * way)), 9 - 0.6 * slope

		target: Place = players[self.at].seen if isinstance(self.at, str) else self.at
		return self.facing(self.next_block(target, ground) if "attack" in self.held else target)

	def next_block(self, target: Place, ground: Ground) -> Place:
		""" The block they dig next, around what they look at: a hand that digs sweeps the floor, and spares what carries them. """
		tops: list[Place] = [
			(x + 0.5, y + 1, z + 0.5) for x, y, z in ground.blocks
			if abs(complex(x + 0.5, z + 0.5) - self.body.spot - 3 * self.body.run) > 1.3
		]
		return min(
			(top for top in tops if dist(top, self.eyes) < REACH), default=target,
			key=lambda top: hypot(top[0] - target[0], top[2] - target[2]) + hypot(*self.view.gap(self.facing(top))) / 25,
		)

	def facing(self, place: Place) -> tuple[float, float]:
		x, y, z = place
		way: complex = complex(x, z) - self.body.spot
		return degrees(phase(-1j * way)), degrees(atan2(self.body.eyes - y, abs(way)))

	@property
	def eyes(self) -> Place:
		return self.body.x, self.body.eyes, self.body.z

	@property
	def seen(self) -> Place:
		""" Where the others believe they are. """
		late: Key = self.path[max(len(self.path) - LAG, 0)]
		return late.x, late.y + CHEST, late.z

	def steer(self) -> set[str]:
		""" The keys that lead to the next place, from where they look. """
		while self.route and self.is_past(self.to_next):
			self.route.pop(0)
		if not self.route:
			return set()

		way: complex = (self.ahead(1.5) - self.body.spot) * rect(1, -radians(self.view.yaw))
		if self.at == AHEAD:
			return {"forward"} if way.imag > 0 else set()
		amounts: dict[str, float] = {"forward": way.imag, "back": -way.imag, "left": way.real, "right": -way.real}
		return {key for key, amount in amounts.items() if amount > abs(way) * (0.3 if key in self.keys else 0.5)}

	def leap(self, tick: int, ground: Ground) -> set[str]:
		is_tapped: bool = any(start <= tick < start + TAP for start in self.script.jumps)
		is_running: bool = bool(self.route) and "sneak" not in self.held
		return {"jump"} if is_tapped or (is_running and self.body.is_at_edge(ground)) else set()

	def is_past(self, way: complex) -> bool:
		""" Whether a place, `way` from them, is reached or left behind. """
		return abs(way) < NEAR or (abs(way) < 3 and (way * self.body.run.conjugate()).real < 0)

	@property
	def to_next(self) -> complex:
		x, _, z = self.route[0]
		return complex(x, z) - self.body.spot

	def ahead(self, distance: float) -> complex:
		""" The point of their route that far from them, or its end. """
		here: complex = self.body.spot
		for x, _, z in self.route:
			way: complex = complex(x, z) - here
			if abs(way) > distance:
				return here + way * distance / abs(way)
			distance -= abs(way)
			here += way
		return here

	def dig(self, tick: int, ground: Ground) -> None:
		""" Break the block they look at: a shovel goes through snow in one tick. """
		down: float = radians(self.view.pitch)
		way: complex = 1j * rect(cos(down), radians(self.view.yaw))
		block: Block | None = ground.aimed(self.eyes, (way.real, -sin(down), way.imag), REACH)
		if block:
			ground.blocks.remove(block)
			self.broken.append((tick, block))
			self.show(tick, "swing @s mainhand whack 6")

	def stride(self, tick: int, length: float) -> None:
		""" Let see and hear their feet as the game does. """
		self.strides += 0.6 * length
		if not self.body.is_grounded:
			return
		if self.body.is_sprinting:
			self.show(tick, f'particle block{{block_state:"minecraft:{self.floor.block}"}} ~ ~0.1 ~ 0 1.5 0 1 0')
		if self.strides > self.next_step:
			self.next_step = int(self.strides) + 1
			self.show(tick, f"playsound minecraft:block.{self.floor.sound}.step ambient @a[distance=..16] ~ ~ ~ 0.3")

	def show(self, tick: int, commands: str) -> None:
		""" Note commands that run at a tick, together with the tick before when they already did. """
		spans: list[tuple[int, int]] = self.shown.setdefault(commands, [])
		start: int = spans.pop()[0] if spans and spans[-1][1] == tick - 1 else tick
		spans.append((start, tick))


# Functions
def record(
	scripts: Mapping[str, Script], solids: tuple[Box, ...], floor: Floor, blocks: frozenset[Block] = frozenset(),
	placed: Mapping[Block, int] = {}, ice: float | None = None, last: int = 112,
) -> dict[str, Take]:
	""" Let players play their scripts together, up to the tick `last`.

	Args:
		solids: What stops them.
		blocks: What stops them too, but breaks.
		placed: Tick from which each block that somebody places is there.
		ice:    Height of a floor of blue ice, where they slide.

	>>> runner = Script(Key(0, 0.5, 64, 0.5), (Move(0, to=((0.5, 64, 90),), keys="sprint"),), jumps=(20,))
	>>> path = record({"runner": runner}, solids=((-9, 63, -9, 9, 64, 99),), floor=Floor("stone", "stone"))["runner"].path
	>>> [(round(path[tick].y, 2), round(path[tick].z)) for tick in (0, 20, 26)]
	[(64, 0), (64, 6), (65.25, 8)]
	"""
	ground = Ground(solids, set(blocks), ice)
	players: dict[str, Player] = {
		name: Player(
			script=script, floor=script.floor or floor, path=[script.start], wanted=(script.start.yaw, script.start.pitch),
			body=Body(script.start.x, script.start.y, script.start.z, script.start.yaw, script.speed),
			view=View(script.start.yaw, script.start.pitch, chance=Random(name)),
		)
		for name, script in scripts.items()
	}
	for tick in range(last):
		ground.blocks.update(block for block, start in placed.items() if start == tick + 1)
		for player in players.values():
			player.play(tick, players, ground)
	return {name: player.take() for name, player in players.items()}

