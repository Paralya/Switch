""" The dialogue box itself: a night sky with dust in slow orbits and far shooting stars, inside a border two lights run around.

Everything comes back to its first place after LOOP_TICKS, so the pictures play in a loop.
"""
# Imports
import functools
import math
import random
from dataclasses import dataclass

from PIL import Image, ImageDraw

from .layout import BOX_HEIGHT, BOX_WIDTH, LOOP_TICKS, TURN_TICKS

type Color = tuple[int, int, int]
type Canvas = dict[tuple[int, int], tuple[Color, float]]
""" Colour and opacity to lay on some pixels. """

# Constants
HEAT: tuple[Color, ...] = ((18, 58, 122), (46, 155, 255), (0, 229, 255), (216, 251, 255))
""" The light of the border, from its dimmest to its brightest. """
TOP, BOTTOM, EDGE = (12, 28, 61), (6, 13, 32), (3, 8, 18)
INNER: int = 3
""" Thickness of the frame around the sky. """

BORDER_WIDTH, BORDER_HEIGHT = BOX_WIDTH - 3, BOX_HEIGHT - 3
AROUND: int = 2 * (BORDER_WIDTH + BORDER_HEIGHT)


# Classes
@dataclass(frozen=True)
class Meteor:
	""" A shooting star seen from very far, going one pixel down for two to the left. """
	start: int
	x: int
	y: int
	speed: float
	tail: int
	life: int
	light: float

	@classmethod
	def random(cls, noise: random.Random, start: int) -> Meteor:
		""" Most of them pass on the right, where the text leaves room. """
		left: int = 72 if noise.random() < 0.25 else 185
		return cls(
			start=start, x=noise.randint(left, BOX_WIDTH - 7), y=noise.randint(4, 40),
			speed=noise.uniform(1.5, 2.6), tail=noise.randint(4, 7), life=noise.randint(9, 13), light=noise.uniform(0.6, 1),
		)

	def pixels(self, age: int) -> Canvas:
		if age > self.life:
			return {}
		shine: float = self.light * math.sin(math.pi * (age + 0.7) / (self.life + 1.4)) ** 0.6
		head: int = round(age * self.speed)
		return {
			(self.x - head + step, self.y + (head - step) // 2): (
				mix(HEAT[3], HEAT[1], step / self.tail) if step else (255, 255, 255), shine * (1 - 0.8 * step / (self.tail + 1)),
			)
			for step in range(min(self.tail, head) + 1)
		}


@dataclass(frozen=True)
class Orbit:
	""" Grains of dust evenly spread on an ellipse, each of which takes the place of another one by the end of the loop. """
	radius: float
	phase: float
	grains: int
	steps: int
	""" Places a grain moves by in a loop. """

	@classmethod
	def random(cls, noise: random.Random) -> Orbit:
		radius, grains = noise.uniform(20, 126), noise.randint(2, 5)
		pixels: float = 1.3 * noise.uniform(0.6, 1.4) * LOOP_TICKS
		return cls(radius=radius, phase=noise.uniform(0, math.tau), grains=grains, steps=max(round(pixels * grains / (math.tau * radius)), 1))

	def pixels(self, tick: int) -> Canvas:
		canvas: Canvas = {}
		for grain in range(self.grains):
			angle: float = self.phase + math.tau * (grain + self.steps * tick / LOOP_TICKS) / self.grains
			for tail in range(3, -1, -1):
				turned: float = angle - tail * 1.3 / self.radius
				place = round(BOX_WIDTH / 2 + self.radius * math.cos(turned)), round(BOX_HEIGHT / 2 + self.radius * 0.3 * math.sin(turned))
				canvas[place] = (HEAT[1], 0.33 - 0.08 * tail)
		return canvas


# Functions
def mix(a: Color, b: Color, x: float) -> Color:
	return round(a[0] + (b[0] - a[0]) * x), round(a[1] + (b[1] - a[1]) * x), round(a[2] + (b[2] - a[2]) * x)


@functools.cache
def heat(level: int) -> Color:
	""" The light of the border, from 0 to 60. """
	index: int = min(level // 20, 2)
	return mix(HEAT[index], HEAT[index + 1], level / 20 - index)


@functools.cache
def border() -> list[tuple[tuple[int, int], tuple[int, int]]]:
	""" Every pixel of the lit line, clockwise from its top left corner, and the one beside it inside the box. """
	right, bottom = 1 + BORDER_WIDTH, 1 + BORDER_HEIGHT
	return [
		*(((1 + step, 1), (1 + step, 2)) for step in range(BORDER_WIDTH)),
		*(((right, 1 + step), (right - 1, 1 + step)) for step in range(BORDER_HEIGHT)),
		*(((right - step, bottom), (right - step, bottom - 1)) for step in range(BORDER_WIDTH)),
		*(((1, bottom - step), (2, bottom - step)) for step in range(BORDER_HEIGHT)),
	]


@functools.cache
def sky() -> Image.Image:
	image: Image.Image = Image.new("RGBA", (BOX_WIDTH, BOX_HEIGHT))
	draw = ImageDraw.Draw(image)
	draw.rounded_rectangle((0, 0, BOX_WIDTH - 1, BOX_HEIGHT - 1), INNER, fill=EDGE)
	for y in range(INNER, BOX_HEIGHT - INNER):
		draw.line((INNER, y, BOX_WIDTH - INNER - 1, y), fill=mix(TOP, BOTTOM, y / BOX_HEIGHT))
	return image


@functools.cache
def dust() -> list[Orbit]:
	noise: random.Random = random.Random(9)
	return [Orbit.random(noise) for _ in range(12)]


@functools.cache
def meteors() -> list[Meteor]:
	""" One every half second or so. """
	noise: random.Random = random.Random(14)
	starts: list[int] = [0]
	while starts[-1] < LOOP_TICKS - 15:
		starts.append(starts[-1] + noise.randint(6, 15))
	return [Meteor.random(noise, start) for start in starts]


def in_sky(canvas: Canvas) -> Canvas:
	return {(x, y): paint for (x, y), paint in canvas.items() if INNER <= x < BOX_WIDTH - INNER and INNER <= y < BOX_HEIGHT - INNER}


def panel(tick: int, flash: float = 0) -> Image.Image:
	""" The empty box at a tick of its loop.

	Args:
		flash: Light added to the whole border, 1 for its brightest.
	"""
	image: Image.Image = sky().copy()
	pixels = image.load()
	assert pixels is not None
	for canvas in (*(orbit.pixels(tick) for orbit in dust()), *(meteor.pixels((tick - meteor.start) % LOOP_TICKS) for meteor in meteors())):
		for place, (color, opacity) in in_sky(canvas).items():
			under = pixels[place]
			assert isinstance(under, tuple)
			pixels[place] = mix((under[0], under[1], under[2]), color, opacity)

	# Two lights opposite each other, that go around once in a loop
	half: float = AROUND / 2
	for step, (line, inside) in enumerate(border()):
		behind: float = (AROUND * tick / LOOP_TICKS - step) % half
		trail: float = max(math.exp(-behind / 55), math.exp(-(half - behind) / 5))
		wave: float = math.sin(math.tau * (5 * step / AROUND - 2 * tick / LOOP_TICKS))
		glow: float = min(0.24 + 0.08 * wave + 0.72 * trail + flash, 1)
		pixels[inside] = heat(round(60 * max(glow - 0.3, 0) * 0.8))
		pixels[line] = heat(round(60 * glow))
	return image


def turn(tick: int) -> Image.Image:
	""" What a new page lays over the box: its border flashes, and three shooting stars pass together. """
	image: Image.Image = Image.new("RGBA", (BOX_WIDTH, BOX_HEIGHT))
	light: int = round(220 * math.exp(-0.28 * tick) * (1 - tick / TURN_TICKS))
	for line, _ in border():
		image.putpixel(line, (*HEAT[3], light))

	noise: random.Random = random.Random(3)
	for start in (0, 1, 3):
		meteor: Meteor = Meteor.random(noise, start)
		if tick >= start:
			for place, (color, opacity) in in_sky(meteor.pixels(tick - start)).items():
				image.putpixel(place, (*color, round(255 * opacity)))
	return image


def arrow(frame: int) -> Image.Image:
	""" Says that a click shows the next page. """
	image: Image.Image = Image.new("RGBA", (11, 9))
	draw = ImageDraw.Draw(image)
	draw.polygon([(0, frame), (10, frame), (5, frame + 6)], fill=HEAT[0])
	draw.polygon([(2, frame + 1), (8, frame + 1), (5, frame + 4)], fill=HEAT[3])
	return image


def marker(frame: int) -> Image.Image:
	""" A bar that fades to the right, with a point that nudges the choice. """
	image: Image.Image = Image.new("RGBA", (188, 11))
	draw = ImageDraw.Draw(image)
	for x in range(image.width):
		draw.line((x, 0, x, 10), fill=(*HEAT[1], round(120 * (1 - x / image.width) ** 1.3)))
	draw.line((0, 0, 0, 10), fill=HEAT[2])
	draw.polygon([(3 + frame, 2), (3 + frame, 8), (6 + frame, 5)], fill=HEAT[3])
	return image

