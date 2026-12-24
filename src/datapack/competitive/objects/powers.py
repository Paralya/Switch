""" What the theft, the curse and the blessing of the auctions do, at once and in front of everyone. """
# Imports
from stewbeet import Mem, write_function

from ...utils.score import play
from ..definitions import MAX_GROUPS, Trigger
from ..texts import ATTACHED, unit, value
from .common import group_name, play_guard, proclaim, refuse, use
from .definitions import EFFECT_GAMES, THEFT_POINTS, THING, Thing

# Constants
THEFT, HEX, BLESSING = (THING[key] for key in ("theft", "hex", "blessing"))


# Functions
def write_powers() -> None:
	write_names()
	write_theft()
	write_hex()
	write_blessing()


def write_names() -> None:
	""" Write objects/read_names, which copies the names of the group that plays and of the one it aims at. """
	ns: str = Mem.ctx.project_id
	store: str = f"storage {ns}:competitive"
	write_function(f"{ns}:competitive/objects/read_names", f"""
$data modify {store} temp.actor set from {store} groups.$(group)
$data modify {store} temp.aimed set from {store} groups.$(target)
""")


def write_theft() -> None:
	""" Write objects/use_theft, which moves up to THEFT_POINTS points from a group to the player's. """
	ns: str = Mem.ctx.project_id
	stolen: str = f"#stolen {ns}.competitive"
	write_aimed(THEFT, Trigger.ROB, f"""
$scoreboard players operation {stolen} = #group_$(target) {ns}.competitive.points
scoreboard players operation {stolen} < #{THEFT_POINTS} {ns}.data
{refuse(f"if score {stolen} matches ..0", "penniless")}
$scoreboard players operation #group_$(target) {ns}.competitive.points -= {stolen}
$scoreboard players operation #group_$(target) {ns}.competitive.lost += {stolen}
$scoreboard players operation #group_$(group) {ns}.competitive.points += {stolen}
$scoreboard players operation #group_$(group) {ns}.competitive.taken += {stolen}
function {ns}:competitive/objects/read_names with storage {ns}:competitive temp
{use(THEFT, aimed=True, amount="#stolen")}
{proclaim(
	THEFT, ("VOL !", "THEFT!"),
	[group_name("temp.actor", "fr"), " prend ", value("#stolen"), " ", unit(), " à ", group_name("temp.aimed", "fr")],
	[group_name("temp.actor", "en"), " takes ", value("#stolen"), " ", unit(), " from ", group_name("temp.aimed", "en")],
)}
{play(ATTACHED, "entity.witch.celebrate", 0.7, 1.1)}
{play(ATTACHED, "item.bundle.remove_one", 1, 0.7)}
""")


def write_hex() -> None:
	""" Write objects/use_hex, whose games are counted by objects/settle. """
	ns: str = Mem.ctx.project_id
	write_aimed(HEX, Trigger.HEX, f"""
$scoreboard players operation #taken {ns}.competitive = #group_$(target) {ns}.competitive.hexed
{refuse(f"if score #taken {ns}.competitive matches 1..", "hexed")}
$scoreboard players set #group_$(target) {ns}.competitive.hexed {EFFECT_GAMES}
function {ns}:competitive/objects/read_names with storage {ns}:competitive temp
{use(HEX, aimed=True)}
{proclaim(
	HEX, ("MALÉDICTION", "CURSE"),
	[group_name("temp.actor", "fr"), " maudit ", group_name("temp.aimed", "fr"), f" pour {EFFECT_GAMES} parties"],
	[group_name("temp.actor", "en"), " curses ", group_name("temp.aimed", "en"), f" for {EFFECT_GAMES} games"],
)}
{play(ATTACHED, "entity.evoker.prepare_wololo", 0.8, 0.6)}
{play(ATTACHED, "entity.wither.ambient", 0.35, 0.7)}
""")


def write_aimed(thing: Thing, base: Trigger, effect: str) -> None:
	""" Write objects/use_<key>, which uses a thing on the group read from the trigger.

	Args:
		base:   Value of the trigger for the group number 0.
		effect: Macro lines that read the numbers $(group) and $(target).
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects/use_{thing.key}"
	store: str = f"storage {ns}:competitive"
	write_function(path, f"""
{play_guard(thing)}
scoreboard players remove #value {ns}.competitive {base}
execute unless score #value {ns}.competitive matches 1..{MAX_GROUPS} run return fail
execute if score #value {ns}.competitive = @s {ns}.competitive.group run return fail
execute store result {store} temp.target int 1 run scoreboard players get #value {ns}.competitive
function {path}_group with {store} temp
""")
	write_function(f"{path}_group", f"""
$execute unless data {store} members[{{group:$(target)}}] run return fail
{effect}
function {ns}:competitive/board/build
dialog clear @s
""")


def write_blessing() -> None:
	""" Write objects/use_blessing, for the player's own group. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects/use_blessing"
	write_function(path, f"""
{play_guard(BLESSING)}
{refuse(f"if score #blessed {ns}.competitive matches 1..", "blessed")}
function {path}_group with storage {ns}:competitive temp
""")
	write_function(f"{path}_group", f"""
$scoreboard players set #group_$(group) {ns}.competitive.blessed {EFFECT_GAMES}
$data modify storage {ns}:competitive temp.actor set from storage {ns}:competitive groups.$(group)
{use(BLESSING)}
{proclaim(
	BLESSING, ("BÉNÉDICTION", "BLESSING"),
	[group_name("temp.actor", "fr"), f" : points x1.5 pendant {EFFECT_GAMES} parties"],
	[group_name("temp.actor", "en"), f": points x1.5 for {EFFECT_GAMES} games"],
)}
{play(ATTACHED, "item.totem.use", 0.4, 1.3)}
{play(ATTACHED, "block.beacon.power_select", 0.7, 1.4)}
function {ns}:competitive/board/build
dialog clear @s
""")

