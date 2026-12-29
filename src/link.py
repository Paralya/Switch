
# Imports
import stouputils as stp
from stewbeet import Context, Mem, write_load_file, write_tick_file

from .datapack.advancements.main import main as automatic_advancements
from .datapack.border.main import main as border
from .datapack.community.main import main as community
from .datapack.competitive.main import main as competitive
from .datapack.cosmetics.main import main as cosmetics
from .datapack.devtools.main import main as devtools
from .datapack.engine.main import main as engine
from .datapack.lobby.main import main as lobby
from .datapack.maps.generation.main import main as generate_survival_maps
from .datapack.maps.main import main as maps
from .datapack.modes import generate_all_modes
from .datapack.modes.memory_mine.zone_particles import write_zone_particles as memory_mine
from .datapack.music.main import main as music
from .datapack.player.main import main as player
from .datapack.prestige.main import main as prestige
from .datapack.root.main import main as root
from .datapack.shop.main import main as shop
from .datapack.stats.main import main as stats
from .datapack.suggestions.main import main as suggestions
from .datapack.translations.main import main as shared_translations
from .datapack.utils.main import main as utils
from .datapack.welcome.main import main as welcome
from .validation import Validation


# Main function is run just before making finalyzing the build process (zip, headers, lang, ...)
@stp.handle_error
@stp.measure_time(message="Execution time of 'src.link'")
def beet_default(ctx: Context) -> None:

	# Load the real load function and tick the real tick function
	ns: str = Mem.ctx.project_id
	write_load_file(f"function {ns}:load")
	write_tick_file(f"function {ns}:tick")
	# One block only: the game applies every path to every namespace, and the hook needs its versioned advancements
	ctx.data.mcmeta.data["filter"] = {"block": [{"namespace": "minecraft|grappling_hook", "path": r"advancement/(?!v\d)"}]}

	# Generate all modes related logics
	generate_all_modes()

	# Call all links
	shared_translations()
	root()
	utils()
	maps()
	music()
	lobby()
	suggestions()
	stats()
	engine()
	player()
	devtools()
	memory_mine()
	generate_survival_maps()
	border()
	automatic_advancements()
	community()
	cosmetics()
	shop()
	prestige()
	welcome()
	competitive()

	# Fail the build on a mode, group or map declaration that would only break in game
	Validation.run()

