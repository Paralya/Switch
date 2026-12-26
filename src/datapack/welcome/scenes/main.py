""" The six scenes, in the order of the faces of the cube, and the functions that make their actors play. """
# Imports
from stewbeet import Mem, write_function

from .betray import BETRAY
from .dig import DIG
from .dodge import DODGE
from .pillars import PILLARS
from .scene import Scene
from .shoot import SHOOT
from .stage import write_scene
from .survive import SURVIVE

# Constants
SCENES: tuple[Scene, ...] = (DODGE, DIG, SHOOT, BETRAY, PILLARS, SURVIVE)


# Functions
def write_scenes() -> None:
	""" Write the functions of the actors. `welcome/scenes/tick` is to run every tick while `#welcome_actors` is 1 or more. """
	ns: str = Mem.ctx.project_id
	for scene in SCENES:
		write_scene(scene)
	played: str = "\n".join(
		f"execute if score #welcome_{scene.id} {ns}.data matches 1.. run function {ns}:welcome/scenes/{scene.id}/tick" for scene in SCENES
	)
	write_function(f"{ns}:welcome/scenes/tick", f"""
scoreboard players remove #welcome_actors {ns}.data 1
{played}
execute if score #welcome_actors {ns}.data matches 0 run data remove storage {ns}:welcome frames
""")
	write_function(f"{ns}:welcome/scenes/move", "$tp @s $(at)")

