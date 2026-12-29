""" The opening of each level of prestige. Giving a level another opening is one edit of OPENINGS. """
# Imports
from .chains import CHAINS
from .collapse import COLLAPSE
from .constellation import CONSTELLATION
from .depths import DEPTHS
from .extinction import EXTINCTION
from .mirror import MIRROR
from .offering import OFFERING
from .opening import Opening
from .phoenix import PHOENIX
from .storm import STORM
from .zenith import ZENITH

# Constants
OPENINGS: dict[int, Opening] = {
	1: OFFERING,
	2: EXTINCTION,
	3: ZENITH,
	4: COLLAPSE,
	5: CHAINS,
	6: PHOENIX,
	7: MIRROR,
	8: CONSTELLATION,
	9: STORM,
	10: DEPTHS,
}
""" By rank, the most impressive last. """

