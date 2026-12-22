""" Pixel art frost that grows over the whole screen: ferns of ice leave the edges, curl, fork and stop where they meet, then the glass freezes between them. """
# Imports
import heapq
import itertools
import random
from collections.abc import Iterator
from dataclasses import dataclass, replace

from PIL import Image

# Constants
FROST_SIZE: tuple[int, int] = (480, 270)
BAR_HEIGHT: int = 28
""" Pixels a cinema bar hides at the top and at the bottom: the ferns there have grown out of it when the ones of the sides leave. """

DIRECTIONS: tuple[tuple[float, float], ...] = (
	(1, 0), (1, 0.5), (1, 1), (0.5, 1), (0, 1), (-0.5, 1), (-1, 1), (-1, 0.5),
	(-1, 0), (-1, -0.5), (-1, -1), (-0.5, -1), (0, -1), (0.5, -1), (1, -1), (1, -0.5),
)
""" The slopes that draw an even line of pixels, turning clockwise. """

STEM, BRANCH, TWIG = range(3)
SPEEDS: tuple[float, ...] = (1, 0.8, 0.6)
""" Pixels per unit of time, by kind of needle. """

GLASS_DELAY: float = 2.2
""" Units of time the glass takes to freeze over one pixel beside a fern. """

FLAKE: tuple[str, ...] = ("..3..", "1.3.1", ".242.", "33433", ".242.", "1.3.1", "..3..")
FLAKES: int = 160
STREAKS: int = 5200

type Pixel = tuple[int, int]


# Classes
@dataclass(frozen=True, kw_only=True)
class Needle:
	""" The tip of a needle of ice at one moment of its growth. """
	x: float
	y: float
	facing: int
	kind: int
	left: int
	""" Pixels it can still grow. """
	bend: int = 0
	""" Which way it curls, 1 being clockwise. """
	straight: int = 1000
	""" Pixels between two bends. """
	shade: int = 4
	done: int = 0

	@property
	def pixel(self) -> Pixel:
		return int(self.x + 0.5), int(self.y + 0.5)

	def grown(self) -> Needle:
		facing: int = (self.facing + (self.bend if self.done % self.straight == self.straight - 1 else 0)) % len(DIRECTIONS)
		x, y = DIRECTIONS[facing]
		return replace(self, x=self.x + x, y=self.y + y, facing=facing, left=self.left - 1, done=self.done + 1)

	def is_blocked(self, times: dict[Pixel, float]) -> bool:
		""" Whether it leaves the screen, or touches another needle once it is away from the one it grew from. """
		x, y = self.pixel
		if not (0 <= x < FROST_SIZE[0] and 0 <= y < FROST_SIZE[1]) or (x, y) in times:
			return True
		ahead_x, ahead_y = DIRECTIONS[self.facing]
		return self.done > 2 and any((x + round(ahead_x * step), y + round(ahead_y * step)) in times for step in (1, 2))

	def forks(self, generator: random.Random) -> list[Needle]:
		""" The needles that leave from here: feathers curling back along a stem, on both sides, and twigs on the outer side of a feather. """
		if self.kind == STEM and self.done % 6 == 3 and self.left > 3:
			longest: int = min(46, 4 + self.left * 2 // 3)
			return [
				replace(
					self, facing=(self.facing + 3 * side) % len(DIRECTIONS), kind=BRANCH, left=generator.randint(longest // 2, longest),
					bend=-side, straight=generator.randint(9, 14), shade=3 if side == self.lit_side() else 2, done=0,
				) for side in (-1, 1)
			]
		if self.kind == BRANCH and self.done % 5 == 4 and self.left > 2:
			return [replace(self, facing=(self.facing - 3 * self.bend) % len(DIRECTIONS), kind=TWIG, left=min(5, 1 + self.left // 3), bend=0, done=0)]
		return []

	def lit_side(self) -> int:
		""" The side of a needle that faces the light, which comes from the top left. """
		x, y = DIRECTIONS[(self.facing + 4) % len(DIRECTIONS)]
		return 1 if x + y < 0 else -1


# Functions
def frost_texture() -> Image.Image:
	""" Red: when the frost reaches a pixel, 0 to 255. Green: its shade, 0 for the glass between the needles, then 1 to 4 from dark to white.
	Blue: the slanted streaks of the glass, as on the blocks of ice, 0 to 2.
	"""
	generator: random.Random = random.Random(11)
	shades: dict[Pixel, int] = {}
	times: dict[Pixel, float] = {}
	grow_ferns(generator, times, shades)
	sprinkle_flakes(generator, times, shades)
	freeze_glass(times)

	streaks: dict[Pixel, int] = {}
	for index in range(STREAKS):
		x, y = generator.randrange(FROST_SIZE[0]), generator.randrange(FROST_SIZE[1])
		streaks |= {(x + step, y - step): 1 + (index % 9 == 0) for step in range(generator.randint(3, 16))}

	last: float = max(times.values())
	image: Image.Image = Image.new("RGB", FROST_SIZE)
	for pixel, time in times.items():
		image.putpixel(pixel, (round(255 * max(time, 0) / last), shades.get(pixel, 0), streaks.get(pixel, 0)))
	return image


def grow_ferns(generator: random.Random, times: dict[Pixel, float], shades: dict[Pixel, int]) -> None:
	order: Iterator[int] = itertools.count()
	tips: list[tuple[float, int, Needle]] = [(time, next(order), stem) for time, stem in stems(generator)]
	heapq.heapify(tips)
	while tips:
		time, _, needle = heapq.heappop(tips)
		if needle.is_blocked(times):
			continue

		times[needle.pixel] = time
		shades[needle.pixel] = max(needle.shade - (needle.left < 3) - (needle.kind == TWIG), 1)
		if needle.left > 0:
			heapq.heappush(tips, (time + 1 / SPEEDS[needle.kind], next(order), needle.grown()))
		for fork in needle.forks(generator):
			heapq.heappush(tips, (time + 2, next(order), fork.grown()))


def stems(generator: random.Random) -> Iterator[tuple[float, Needle]]:
	""" The ferns with when they leave, all around the screen, the ones of the corners first. """
	width, height = FROST_SIZE
	for x in range(4, width, 34):
		for y, facing in ((0, 4), (height - 1, 12)):
			late: float = -BAR_HEIGHT + 34 * (1 - abs(2 * x / width - 1)) + generator.randint(-6, 6)
			yield late, stem(generator, x + generator.randint(-9, 9), y, facing)
	for y in range(BAR_HEIGHT, height - BAR_HEIGHT, 30):
		for x, facing in ((0, 0), (width - 1, 8)):
			yield 26 * (1 - abs(2 * y / height - 1)) + generator.randint(-4, 6), stem(generator, x, y + generator.randint(-6, 6), facing)


def stem(generator: random.Random, x: int, y: int, facing: int) -> Needle:
	bend: int = generator.choice((-1, 1))
	return Needle(
		x=max(x, 0), y=y, facing=(facing - bend * generator.randint(0, 2)) % len(DIRECTIONS), kind=STEM,
		left=generator.randint(90, 240), bend=bend, straight=generator.randint(16, 38),
	)


def sprinkle_flakes(generator: random.Random, times: dict[Pixel, float], shades: dict[Pixel, int]) -> None:
	""" Lonely snowflakes, that land in the empty places before the frost reaches them. """
	flake: dict[Pixel, int] = {(x, y): int(shade) for y, row in enumerate(FLAKE) for x, shade in enumerate(row) if shade != "."}
	for _ in range(FLAKES):
		left, top = generator.randrange(FROST_SIZE[0] - 5), generator.randrange(FROST_SIZE[1] - 7)
		if any((left + x, top + y) in times for x in range(-1, 6) for y in range(-1, 8)):
			continue

		edge: int = min(left, FROST_SIZE[0] - left, top - BAR_HEIGHT, FROST_SIZE[1] - BAR_HEIGHT - top)
		for (x, y), shade in flake.items():
			times[left + x, top + y] = max(edge, 0) + 2 * (abs(x - 2) + abs(y - 3))
			shades[left + x, top + y] = shade


def freeze_glass(times: dict[Pixel, float]) -> None:
	""" Spread the time of the needles to every pixel left. """
	front: list[tuple[float, int, int]] = [(time, x, y) for (x, y), time in times.items()]
	heapq.heapify(front)
	while front:
		time, x, y = heapq.heappop(front)
		for near in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
			if near not in times and 0 <= near[0] < FROST_SIZE[0] and 0 <= near[1] < FROST_SIZE[1]:
				times[near] = time + GLASS_DELAY
				heapq.heappush(front, (time + GLASS_DELAY, *near))

