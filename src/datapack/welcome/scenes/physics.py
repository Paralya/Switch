""" The physics of a player of 26.4.1, tick by tick: where their keys take them, and what stops them.

Horizontal vectors are complex numbers, `x + z * 1j`: multiplying one by `rect(1, radians(yaw))` turns it with the player.
"""
# Imports
from cmath import phase, rect
from collections.abc import Collection, Iterator
from dataclasses import dataclass
from math import ceil, copysign, floor, inf, radians

# Constants
Box = tuple[float, float, float, float, float, float]
""" Two corners, `x1 y1 z1 x2 y2 z2`. """
Block = tuple[int, int, int]

HALF_WIDTH: float = 0.3
STEP: float = 0.6
""" Height a player walks up without jumping. """
SPRINT: float = 1.3
SNEAK: float = 0.3
USE: float = 0.2
""" Factors of the walking speed. """
JUMP: float = 0.42
JUMP_DELAY: int = 10
""" Ticks between two jumps while the key stays down. """
TOUCH: float = 1e-5
""" Distance under which the game takes two movements for the same. """


# Classes
@dataclass(frozen=True)
class Ground:
	""" What a player stands on and runs into. """
	solids: tuple[Box, ...]
	blocks: set[Block]
	""" The ones that players break and place, which is how they change along the scene. """
	ice: float | None = None
	""" Height of a floor of blue ice, where players slide. """

	def near(self, box: Box) -> list[Box]:
		""" Solids and blocks that go into a box. """
		x1, y1, z1, x2, y2, z2 = box
		return [
			*(solid for solid in self.solids if solid[0] < x2 and solid[3] > x1 and solid[1] < y2 and solid[4] > y1 and solid[2] < z2 and solid[5] > z1),
			*(
				(x, y, z, x + 1, y + 1, z + 1)
				for x in range(floor(x1), ceil(x2)) for y in range(floor(y1), ceil(y2)) for z in range(floor(z1), ceil(z2))
				if (x, y, z) in self.blocks
			),
		]

	def aimed(self, eyes: tuple[float, float, float], way: tuple[float, float, float], reach: float) -> Block | None:
		""" The block somebody looks at, None when it is out of reach or behind a solid. """
		x1, y1, z1, x2, y2, z2 = (
			pick(start, start + reach * step) for pick in (min, max) for start, step in zip(eyes, way, strict=True)
		)
		distance, box = min(((entry(box, eyes, way), box) for box in self.near((x1, y1, z1, x2, y2, z2))), default=(inf, None))
		block: Block | None = (int(box[0]), int(box[1]), int(box[2])) if box else None
		return block if distance <= reach and block in self.blocks else None


# Every tick moves it
@dataclass
class Body:
	""" A player, whose feet are at x y z. """
	x: float
	y: float
	z: float
	yaw: float
	speed: float = 1
	""" Factor of an effect such as Speed on the strides. """
	run: complex = 0
	rise: float = -0.0784
	""" Speed, horizontal then vertical: gravity pulls at those who stand too, and the floor takes it back. """
	jump_delay: int = 0
	is_grounded: bool = True
	is_sprinting: bool = False
	is_sneaking: bool = False
	is_blocked: bool = False
	""" Whether they ran into a wall at the last tick. """

	@property
	def spot(self) -> complex:
		return complex(self.x, self.z)

	@property
	def eyes(self) -> float:
		return self.y + (1.27 if self.is_sneaking else 1.62)

	@property
	def box(self) -> Box:
		height: float = 1.5 if self.is_sneaking else 1.8
		return self.x - HALF_WIDTH, self.y, self.z - HALF_WIDTH, self.x + HALF_WIDTH, self.y + height, self.z + HALF_WIDTH

	def is_at_edge(self, ground: Ground) -> bool:
		""" Whether their next steps lead over a drop of three blocks, when they are on their feet to see it. """
		x1, y, z1, x2, _, z2 = self.box
		dx, dz = 1.5 * self.run.real, 1.5 * self.run.imag
		return self.is_grounded and not ground.near((x1 + dx, y - 3, z1 + dz, x2 + dx, y, z2 + dz))

	def tick(self, keys: Collection[str], ground: Ground) -> None:
		""" Move for one tick with these keys held down, among forward, back, left, right, jump, sneak, sprint and use. """
		steer: complex = ("left" in keys) - ("right" in keys) + 1j * (("forward" in keys) - ("back" in keys))
		self.is_sprinting = steer.imag > 0 and not self.is_blocked and (
			self.is_sprinting or ("sprint" in keys and "use" not in keys and not self.is_sneaking)
		)
		self.run = self.run if abs(self.run) >= 0.003 else 0
		self.rise = self.rise if abs(self.rise) >= 0.003 else 0
		self.jump("jump" in keys)

		# A diagonal is as long as its two keys, but nobody walks faster than their full speed
		effort: float = min(0.98 * max(abs(steer), 1) * (SNEAK if self.is_sneaking else 1) * (USE if "use" in keys else 1), 1)
		slip: float = 0.989 if self.y == ground.ice else 0.6
		grip: float = (0.1 * self.speed * (0.6 / slip) ** 3 if self.is_grounded else 0.02) * (SPRINT if self.is_sprinting else 1)
		push: complex = effort * grip * rect(1, radians(self.yaw)) * steer / max(abs(steer), 1)
		drag: float = 0.91 * (slip if self.is_grounded else 1)
		self.run += push
		self.move(push, ground, is_careful="sneak" in keys)

		self.run *= drag
		self.rise = (self.rise - 0.08) * 0.98
		self.is_sneaking = "sneak" in keys

	def jump(self, is_pressed: bool) -> None:
		self.jump_delay = max(self.jump_delay - 1, 0) if is_pressed else 0
		if is_pressed and self.is_grounded and not self.jump_delay:
			self.jump_delay = JUMP_DELAY
			self.rise = JUMP
			self.run += 0.2j * rect(1, radians(self.yaw)) if self.is_sprinting else 0

	def move(self, push: complex, ground: Ground, *, is_careful: bool) -> None:
		""" Go as far as the solids allow, and lose the speed they take.

		Args:
			push:       Where the keys lead: grazing a wall that way does not end a sprint.
			is_careful: Whether to stay on the edge of what they stand on.
		"""
		way: complex = self.back_off(ground) if is_careful and self.is_grounded and self.rise <= 0 else self.run
		x1, y1, z1, x2, y2, z2 = self.box
		solids: list[Box] = ground.near((
			x1 + min(way.real, 0), y1 + min(self.rise, 0) - TOUCH, z1 + min(way.imag, 0),
			x2 + max(way.real, 0), y2 + max(self.rise, 0) + STEP, z2 + max(way.imag, 0),
		))
		moved, up = slide(self.box, way, self.rise, solids)
		is_landing: bool = self.rise < 0 and up != self.rise
		if moved != way and (is_landing or self.is_grounded):
			moved, up = climb(self.box, way, moved, up if is_landing else 0, solids) or (moved, up)

		self.x, self.y, self.z = self.x + moved.real, self.y + up, self.z + moved.imag
		hits_x, hits_z = abs(moved.real - way.real) > TOUCH, abs(moved.imag - way.imag) > TOUCH
		self.is_blocked = (hits_x or hits_z) and not (abs(moved) > 0.003 and abs(phase(push / moved)) < 0.1396)
		self.run = complex(0 if hits_x else self.run.real, 0 if hits_z else self.run.imag)
		self.rise = self.rise if up == self.rise else 0
		self.is_grounded = is_landing

	def back_off(self, ground: Ground) -> complex:
		""" The step they take while sneaking, cut short where it would end over a drop. """
		x1, y, z1, x2, _, z2 = self.box

		def is_drop(dx: float, dz: float) -> bool:
			return not ground.near((x1 + dx + 1e-7, y - STEP - 1e-7, z1 + dz + 1e-7, x2 + dx - 1e-7, y, z2 + dz - 1e-7))

		dx, dz = self.run.real, self.run.imag
		while dx and is_drop(dx, 0):
			dx = shorten(dx)
		while dz and is_drop(0, dz):
			dz = shorten(dz)

		while dx and dz and is_drop(dx, dz):
			dx, dz = shorten(dx), shorten(dz)
		return complex(dx, dz)


# Functions
def entry(box: Box, eyes: tuple[float, float, float], way: tuple[float, float, float]) -> float:
	""" How far a line goes before it enters a box, infinity when it never does. """
	spans: list[list[float]] = [
		sorted(((box[axis] - eyes[axis]) / (way[axis] or 1e-9), (box[axis + 3] - eyes[axis]) / (way[axis] or 1e-9))) for axis in range(3)
	]
	enters, leaves = max(span[0] for span in spans), min(span[1] for span in spans)
	return enters if 0 <= enters <= leaves else inf


def shorten(step: float) -> float:
	return 0 if abs(step) <= 0.05 else step - copysign(0.05, step)


def slide(box: Box, way: complex, up: float, solids: list[Box]) -> tuple[complex, float]:
	""" What is left of a movement, horizontal then vertical, once the solids have stopped it: height first, then the longest side. """
	up = clear(box, 1, up, solids)
	box = shift(box, 0, up)

	if abs(way.real) < abs(way.imag):
		dz: float = clear(box, 2, way.imag, solids)
		return complex(clear(shift(box, dz * 1j, 0), 0, way.real, solids), dz), up

	dx: float = clear(box, 0, way.real, solids)
	return complex(dx, clear(shift(box, dx, 0), 2, way.imag, solids)), up


def clear(box: Box, axis: int, distance: float, solids: list[Box]) -> float:
	""" How far a box goes along an axis, 0 for x, 1 for y and 2 for z. """
	others: list[int] = [other for other in range(3) if other != axis]
	for solid in solids:
		if any(solid[other] >= box[other + 3] - 1e-7 or solid[other + 3] <= box[other] + 1e-7 for other in others):
			continue
		if distance > 0 and solid[axis] >= box[axis + 3] - 1e-7:
			distance = min(distance, solid[axis] - box[axis + 3])
		elif distance < 0 and solid[axis + 3] <= box[axis] + 1e-7:
			distance = max(distance, solid[axis + 3] - box[axis])
	return distance if abs(distance) >= 1e-7 else 0


def climb(box: Box, way: complex, moved: complex, up: float, solids: list[Box]) -> tuple[complex, float] | None:
	""" The movement of `slide` with a step up, for somebody it stopped at `moved` on the ground. None when no step helps. """
	feet: Box = shift(box, 0, up)
	for height in steps(feet[1], solids):
		further, above = slide(feet, way, height, solids)
		if abs(further) > abs(moved):
			return further, up + above
	return None


def steps(y: float, solids: list[Box]) -> Iterator[float]:
	yield from sorted({edge - y for solid in solids for edge in (solid[1], solid[4]) if 0 < edge - y <= STEP})


def shift(box: Box, way: complex, up: float) -> Box:
	x1, y1, z1, x2, y2, z2 = box
	return x1 + way.real, y1 + up, z1 + way.imag, x2 + way.real, y2 + up, z2 + way.imag

