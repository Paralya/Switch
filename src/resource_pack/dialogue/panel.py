""" The dialogue box itself: a night sky inside a border, what crosses that sky, and what shows the player where to click.

The pictures hold what never moves. The rest is drawn by the shader, from the orbits and the shooting stars chosen here.
"""
# Imports
import math
import random
from dataclasses import dataclass

from PIL import Image, ImageDraw

from .layout import BOX_HEIGHT, BOX_WIDTH, LOOP_TICKS

type Color = tuple[int, int, int]

# Constants
INNER: int = 3
""" Thickness of the frame around the sky. """

SKY_ALPHA, LINE_ALPHA, INSIDE_ALPHA, HEAT_ALPHA = 254, 252, 251, 250
""" What tells the shader a pixel of the sky, of the lit line, of the dimmer one inside it, and of the heat that is never drawn. """


# Classes
@dataclass(frozen=True)
class Theme:
	""" Colours of the box of a character. """
	heat: tuple[Color, ...]
	""" The light of the border, from its dimmest to its brightest, which the shader reads in the picture of the box. """
	top: Color
	bottom: Color
	""" The two ends of the sky. """
	edge: Color
	back: Color
	""" Behind the face and the name. """
	name: Color

	@classmethod
	def tinted(cls, color: int) -> Theme:
		tint: Color = color >> 16, color >> 8 & 0xFF, color & 0xFF

		def dark(light: float) -> Color:
			""" Squared, since a pale colour turns gray as it gets darker. """
			red, green, blue = (round(light * part * part / 255) for part in tint)
			return red, green, blue

		return cls(
			heat=(dark(0.5), tint, mix(tint, (255, 255, 255), 0.45), mix(tint, (255, 255, 255), 0.85)),
			top=dark(0.25), bottom=dark(0.12), edge=dark(0.06), back=dark(0.45), name=mix(tint, (255, 255, 255), 0.85),
		)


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


NIGHT: Theme = Theme(
	heat=((18, 58, 122), (46, 155, 255), (0, 229, 255), (216, 251, 255)),
	top=(12, 28, 61), bottom=(6, 13, 32), edge=(3, 8, 18), back=(18, 56, 110), name=(226, 251, 255),
)


# Functions
def mix(a: Color, b: Color, x: float) -> Color:
	return round(a[0] + (b[0] - a[0]) * x), round(a[1] + (b[1] - a[1]) * x), round(a[2] + (b[2] - a[2]) * x)


def panel(theme: Theme) -> Image.Image:
	image: Image.Image = Image.new("RGBA", (BOX_WIDTH, BOX_HEIGHT))
	draw = ImageDraw.Draw(image)
	draw.rounded_rectangle((0, 0, BOX_WIDTH - 1, BOX_HEIGHT - 1), INNER, fill=theme.edge)
	draw.rectangle((1, 1, BOX_WIDTH - 2, BOX_HEIGHT - 2), outline=(*theme.heat[1], LINE_ALPHA))
	draw.rectangle((2, 2, BOX_WIDTH - 3, BOX_HEIGHT - 3), outline=(*theme.heat[0], INSIDE_ALPHA))
	for y in range(INNER, BOX_HEIGHT - INNER):
		draw.line((INNER, y, BOX_WIDTH - INNER - 1, y), fill=(*mix(theme.top, theme.bottom, y / BOX_HEIGHT), SKY_ALPHA))
	return image


def dust() -> list[Orbit]:
	noise: random.Random = random.Random(9)
	return [Orbit.random(noise) for _ in range(12)]


def meteors() -> list[Meteor]:
	""" One every half second or so. """
	noise: random.Random = random.Random(14)
	starts: list[int] = [0]
	while starts[-1] < LOOP_TICKS - 15:
		starts.append(starts[-1] + noise.randint(6, 15))
	return [Meteor.random(noise, start) for start in starts]


def turn_meteors() -> list[Meteor]:
	""" The three that pass together when a page turns. """
	noise: random.Random = random.Random(3)
	return [Meteor.random(noise, start) for start in (0, 1, 3)]


def arrow(theme: Theme) -> Image.Image:
	""" Says that a click shows the next page. """
	image: Image.Image = Image.new("RGBA", (11, 7))
	draw = ImageDraw.Draw(image)
	draw.polygon([(0, 0), (10, 0), (5, 6)], fill=theme.heat[0])
	draw.polygon([(2, 1), (8, 1), (5, 4)], fill=theme.heat[3])
	return image


def bar(theme: Theme) -> Image.Image:
	image: Image.Image = Image.new("RGBA", (188, 11))
	draw = ImageDraw.Draw(image)
	for x in range(image.width):
		draw.line((x, 0, x, 10), fill=(*theme.heat[1], round(120 * (1 - x / image.width) ** 1.3)))
	draw.line((0, 0, 0, 10), fill=theme.heat[2])
	return image


def point(theme: Theme) -> Image.Image:
	image: Image.Image = Image.new("RGBA", (4, 7))
	ImageDraw.Draw(image).polygon([(0, 0), (0, 6), (3, 3)], fill=theme.heat[3])
	return image

