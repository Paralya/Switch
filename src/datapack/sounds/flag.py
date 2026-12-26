""" Sounds of a flag game, different for the team of the flag and for the team that wants it. """
# Imports
from stewbeet import Mem, write_function

from ..utils.score import Cue, Part, write_cues

# Constants
EVENTS: dict[str, tuple[list[Cue], list[Cue]]] = {
	"stolen": (
		Part("pling", 0.8, 0, 3, "A4 E4 A4 E4").cues(),
		[Cue(0, "item.armor.equip_leather", 1, 1.2), *Part("harp", 0.9, 0, 2, "C4 E4 G4 C5").cues()],
	),
	"dropped": (
		Part("harp", 0.9, 0, 3, "G4 E4").cues(),
		Part("harp", 0.9, 0, 3, "G4 E4").cues(),
	),
	"returned": (
		Part("chime", 0.8, 0, 3, "C6 G6").cues(),
		Part("bass", 1, 0, 4, "G2 E2").cues(),
	),
	"captured": (
		Part("bass", 1, 0, 4, "G2 E2 C2").cues(),
		[*Part("trumpet", 0.7, 0, 2, "G4 G4 E4+C5 . E4+G4+E5").cues(), *Part("bell", 0.4, 8, 2, "C6 E6 G6").cues()],
	),
}
""" What the team of the flag hears, then what the other team hears. """


# Functions
def write_flag_sounds() -> None:
	""" Write `sounds/flag/<event>`, run as the flag, for the modes with teams named `temp.<color>` or `rush_the_point.<color>`. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:sounds/flag"

	# The tag stays until the next event, for the scheduled notes
	write_function(f"{path}/tag_owners", "\n".join([
		f"tag @a remove {ns}.sounds.flag_owner",
		*(
			f"execute if entity @s[tag={ns}.{color}_flag] run tag @a[team={ns}.{teams}.{color}] add {ns}.sounds.flag_owner"
			for teams in ("temp", "rush_the_point") for color in ("blue", "red")
		),
	]))
	for event, (owners, others) in EVENTS.items():
		write_function(f"{path}/{event}", f"""
function {path}/tag_owners
function {path}/{event}/owners
function {path}/{event}/others
""")
		write_cues(f"{path}/{event}/owners", f"@a[tag=!detached,tag={ns}.sounds.flag_owner]", owners)
		write_cues(f"{path}/{event}/others", f"@a[tag=!detached,tag=!{ns}.sounds.flag_owner]", others)

