
# Imports
from beet import BlockTag
from stewbeet.core import Mem, set_json_encoder

# Paintable surfaces: quartz bricks + every coloured wool / concrete powder / terracotta (no white).
COLORS: dict[str, str] = {
	"orange": "#ff8000", "magenta": "#ff00ff", "light_blue": "#00ffff", "yellow": "#ffff00", "lime": "#00ff00",
	"pink": "#ff00ff", "gray": "#808080", "light_gray": "#c0c0c0", "cyan": "#0080ff", "purple": "#8000ff",
	"blue": "#0000ff", "brown": "#804000", "green": "#008000", "red": "#ff0000", "black": "#000000",
}
""" Colour of the paint, and of its name in the action bar. """


def write_resources() -> None:
	""" Datapack resources owned by the snowball_painter mode. """
	ns: str = Mem.ctx.project_id
	values: list[str] = ["quartz_bricks"]
	for suffix in ("wool", "concrete_powder", "terracotta"):
		values += [f"{c}_{suffix}" for c in COLORS]
	Mem.ctx.data[ns].block_tags["snowball_painter"] = set_json_encoder(BlockTag({"values": values}))

