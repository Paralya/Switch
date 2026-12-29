""" The page of a book behind the text of a suggestion, in the dialogs of the operators.

A dialog has no picture of its own, but it draws items: this one is an oversized flat plane that shows the book of the game itself, one texel per GUI pixel.
The body of the dialog keeps PAGE_HEIGHT pixels for it, and writes the text over it as the description of the item.
"""
# Imports
import stouputils as stp
from beet import ItemModel, Model, Texture
from beet.contrib.vanilla import Vanilla
from stewbeet import Mem

# Constants
PAGE_HEIGHT: int = 184
TEXT_WIDTH: int = 122
""" The 114 pixels of a line in a book, and the padding of 4 pixels a dialog puts around a text. """

BOOK: tuple[int, int, int, int] = (20, 1, 166, 181)
""" Left, top, right and bottom of the book in the picture `gui/book.png` of the game. """

SCALE: int = 4
LOWEST: int = 80
""" Farthest a display translation can move a model, in GUI pixels. """


# Functions
def write_suggestion_page() -> None:
	ns: str = Mem.ctx.project_id
	texture: str = f"{ns}:item/gui/suggestion_page"
	book: Texture = Vanilla(ctx=Mem.ctx).mount("assets/minecraft/textures/gui/book.png").assets.textures["minecraft:gui/book"]
	Mem.ctx.assets[ns].textures["item/gui/suggestion_page"] = Texture(book.image.crop(BOOK))

	# The item starts 1 pixel wide on the left of the text, 2 pixels away from it, and is drawn as if it were 16 x 16
	left, top, right, bottom = BOOK
	x: int = 1 + 2 + TEXT_WIDTH // 2 - 8
	y: int = PAGE_HEIGHT // 2 - 8
	half_width, half_height = (right - left) / 2 / SCALE, (bottom - top) / 2 / SCALE
	middle: float = 8 - (y - LOWEST) / SCALE

	Mem.ctx.assets[ns].models["item/gui/suggestion_page"] = Model(stp.json_dump({
		"textures": {"layer0": texture, "particle": texture},
		"elements": [{
			"from": [8 - half_width, middle - half_height, 8],
			"to": [8 + half_width, middle + half_height, 8],
			"faces": {"south": {"uv": [0, 0, 16, 16], "texture": "#layer0"}},
		}],
		"display": {"gui": {"translation": [x, -LOWEST, 0], "scale": [SCALE, SCALE, SCALE]}},
		"gui_light": "front",
	}, max_level=3))
	Mem.ctx.assets[ns].item_models["gui/suggestion_page"] = ItemModel(stp.json_dump({
		"model": {"type": "minecraft:model", "model": texture},
		"oversized_in_gui": True,
	}, max_level=3))

