""" When a new player who has chosen their language leaves, and the map they start with.

Each one is alone on their maps, where they see their own skin. All of them go to their next map at the same tick, so six can travel at once.
"""
# Imports
from stewbeet import Mem, write_function

from ...resource_pack.welcome.captions import WAITING, band_text
from .definitions import CLICK_TICKS, STAY_TICKS
from .journey import DEPARTURE, LOOP_TICKS
from .scenes.main import SCENES

# Constants
HIDDEN_BODY: str = 'DeathTime:19s,immovable:true,NoGravity:true,active_effects:[{id:"invisibility",duration:-1,show_particles:false}]'
""" NBT of a mannequin nobody sees, which leaves in the tick it is killed. """


# Functions
def waiting(language: str = "10..") -> str:
	""" Selector of the players who have chosen a language and have not left yet.

	Args:
		language: Range of `welcome.language`, 10 for French and 11 for English.
	"""
	ns: str = Mem.ctx.project_id
	return f"@a[scores={{{ns}.welcome=0..{DEPARTURE - 2},{ns}.welcome.language={language}}}]"


def write_departure() -> None:
	""" Write `departure/tick`, to run after all the players while one of them is waiting. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/departure"
	left: int = DEPARTURE - 1
	travelling: str = f"{ns}.welcome={left}..{left + LOOP_TICKS - 1}"
	write_function(f"{ns}:load", f"""
scoreboard players set #welcome_stay {ns}.data {STAY_TICKS}
scoreboard players set #welcome_maps {ns}.data {len(SCENES)}
""")

	# /tick: the first one leaves at once. The next ones leave a multiple of STAY_TICKS later, when everybody goes to their next map
	write_function(f"{path}/tick", f"""
execute store result score #welcome_waited {ns}.data run time query gametime
execute unless entity @a[scores={{{travelling}}}] run scoreboard players operation #welcome_left {ns}.data = #welcome_waited {ns}.data
scoreboard players operation #welcome_waited {ns}.data -= #welcome_left {ns}.data
scoreboard players operation #welcome_waited {ns}.data %= #welcome_stay {ns}.data
execute if score #welcome_waited {ns}.data matches 0 as {waiting()} at @s run function {path}/find

execute store result score #welcome_travelling {ns}.data if entity @a[scores={{{travelling}}}]
execute if score #welcome_travelling {ns}.data matches {len(SCENES)} run function {path}/full
function {path}/gauge/10
function {path}/gauge/11
""")

	# /find: a map is free when nobody is about to reach it
	write_function(f"{path}/find", "\n".join(
		f"scoreboard players set @s {ns}.welcome.place {place}\n"
		f"execute unless entity @a[scores={{{travelling},{ns}.welcome.place={place}}}] run return run function {path}/leave"
		for place in ((rank * STAY_TICKS - CLICK_TICKS - 1) % LOOP_TICKS for rank in range(len(SCENES)))
	))

	# /leave: the player will watch from a body with their height and their look, as a client goes slowly from one eye height to another
	write_function(f"{path}/leave", f"""
scoreboard players set @s {ns}.welcome {left}
data modify storage {ns}:welcome watch.look set from entity @s Rotation
function {path}/watch with storage {ns}:welcome watch
""")
	tags: str = f'Tags:["global.ignore.kill","{ns}.welcome.place","{ns}.welcome.camera"]'
	write_function(f"{path}/watch", f"$summon mannequin ~ ~ ~ {{{tags},Rotation:$(look),{HIDDEN_BODY}}}")

	# /full: the next one leaves once the player who left first is done with the six maps
	write_function(f"{path}/full", f"""
scoreboard players operation #welcome_waited {ns}.data > @a[scores={{{travelling}}}] {ns}.welcome
scoreboard players remove #welcome_waited {ns}.data {left}
scoreboard players operation #welcome_waited {ns}.data /= #welcome_maps {ns}.data
""")
	for language, captions in zip(("10", "11"), WAITING, strict=True):
		steps: int = len(captions) - 1
		write_function(f"{path}/gauge/{language}", "\n".join(
			f"execute if score #welcome_waited {ns}.data matches {1 + (step - 1) * STAY_TICKS // steps}.. "
			f"run return run title {waiting(language)} actionbar {band_text(captions[step])}"
			for step in range(steps, 0, -1)
		) + f"\ntitle {waiting(language)} actionbar {band_text(captions[0])}")

