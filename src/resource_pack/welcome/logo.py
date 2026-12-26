""" The faces of the cube of the server's logo, read back from `assets/switch_no_background.svg` as textures of 16x16 pixels. """
# Imports
import re

import stouputils as stp
from PIL import Image, ImageChops, ImageDraw

# Constants
FACE_SIDE: int = 16
""" Pixels of a side of a face, as on any block of the game. """
PIXEL_UNITS: int = 4
""" Units of the logo file that a pixel takes. """

SIDE_GROUP: int = 5
TOP_GROUP: int = 7
""" Ranks, in the logo file, of the group of the left face with its question mark, and of the top face with its slot. """


# Functions
def logo_face(rank: int) -> Image.Image:
	""" One face of the cube, seen from the front.

	Args:
		rank: SIDE_GROUP or TOP_GROUP.
	"""
	with open(f"{stp.get_root_path(__file__, go_up=3)}/assets/switch_no_background.svg", encoding="utf-8") as file:
		groups: list[str] = re.findall(r'<g transform="matrix[^>]*>(.*?)</g>', file.read(), re.DOTALL)

	face: Image.Image = Image.new("RGB", (FACE_SIDE * PIXEL_UNITS, FACE_SIDE * PIXEL_UNITS))
	for color, outline in re.findall(r'<path fill="(#[0-9a-f]{6})" d="([^"]*)"', groups[rank]):
		face.paste(color, (0, 0), outline_mask(outline, face.size))

	# Read inside each pixel, as Pillow also fills the units under the border of a polygon
	return face.transform((FACE_SIDE, FACE_SIDE), Image.Transform.AFFINE, (PIXEL_UNITS, 0, 0, 0, PIXEL_UNITS, 0))


def outline_mask(outline: str, size: tuple[int, int]) -> Image.Image:
	""" Units inside an SVG path made of straight lines, where a loop inside another one is a hole. """
	mask: Image.Image = Image.new("1", size)
	for loop in re.findall(r"M([^MZ]*)Z", outline):
		inside: Image.Image = Image.new("1", size)
		ImageDraw.Draw(inside).polygon([(int(x), int(y)) for x, y in re.findall(r"(-?\d+) (-?\d+)", loop)], fill=1)
		mask = ImageChops.logical_xor(mask, inside)
	return mask

