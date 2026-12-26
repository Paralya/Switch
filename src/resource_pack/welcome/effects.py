""" Screen effects and pictures of the first login: the cube, the black bands around it, its journey, and what the actors hold. """
# Imports
import stouputils as stp
from beet import ItemModel
from stewbeet import Mem
from stouputils.typing import JsonDict

from ...datapack.welcome.definitions import WAKE_TICKS
from ..intro.bars import cinema_bars
from ..intro.text import Glyph
from .captions import BAND_HEIGHT, write_captions
from .cube import write_cube
from .journey import JOURNEY_EFFECT, write_journey_effect
from .stage_items import write_stage_items

# Constants
CLOSED_EFFECT: str = "welcome/closed"
""" Black screen while the client loads the lobby. """
BANDS_EFFECT: str = "welcome/bands"
""" Opens the screen on the cube, between two black bands. """
WAKE_EFFECT: str = "welcome/wake"
""" Opens it on the place where the player starts. """
EFFECTS: tuple[str, ...] = (JOURNEY_EFFECT, BANDS_EFFECT, WAKE_EFFECT, CLOSED_EFFECT)
""" Every screen effect of the first login, the black one last: it hides the others when a player has them all. """

CLOSED: float = 0.51
""" Height of two bands that meet, a little more than half the screen so that no line shows between them. """
BANDS_TICKS: tuple[int, int] = (2, 20)
WAKE_OPEN_TICKS: tuple[int, int] = (8, WAKE_TICKS - 2)

DRAWN_BOW: str = "welcome/drawn_bow"
""" Item model of the bow the actors hold, always ready to shoot. With `_0` and `_1` after it, the first two stages of its draw. """


# Functions
def write_welcome_effects(glyphs: dict[str, Glyph]) -> None:
	write_cube()
	write_captions(glyphs)
	write_journey_effect(glyphs)
	cinema_bars(CLOSED_EFFECT, (CLOSED, CLOSED), (0, 1))
	cinema_bars(BANDS_EFFECT, (CLOSED, BAND_HEIGHT), BANDS_TICKS)
	cinema_bars(WAKE_EFFECT, (CLOSED, 0.0), WAKE_OPEN_TICKS)
	write_stage_items()

	# The game only draws a bow for somebody who is using it, which a mannequin cannot do
	for stage, name in enumerate((f"{DRAWN_BOW}_0", f"{DRAWN_BOW}_1", DRAWN_BOW)):
		bow: JsonDict = {"type": "minecraft:model", "model": f"minecraft:item/bow_pulling_{stage}"}
		Mem.ctx.assets[Mem.ctx.project_id].item_models[name] = ItemModel(stp.json_dump({"model": bow}))

