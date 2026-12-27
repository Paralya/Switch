""" The six scenes, in the order of the faces of the cube. """
# Imports
from .betray import BETRAY
from .dig import DIG
from .dodge import DODGE
from .pillars import PILLARS
from .scene import Scene
from .shoot import SHOOT
from .survive import SURVIVE

# Constants
SCENES: tuple[Scene, ...] = (DODGE, DIG, SHOOT, BETRAY, PILLARS, SURVIVE)

