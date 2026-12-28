""" The eyes of a player who plays a scene, turned by a hand on a mouse. """
# Imports
from dataclasses import dataclass, field
from itertools import pairwise
from math import hypot, log2, pi, sin
from random import Random

# Constants
FLICK: float = 7
""" Degrees from which the hand jumps to its target instead of following it. """


# Classes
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

