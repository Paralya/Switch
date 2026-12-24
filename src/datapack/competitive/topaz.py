""" Topaz, the money of a session: a group earns some after each game, spends it in the shop and turns what is left into points at the end.

The score {ns}.competitive.topaz of #group_<number> holds it. Only the group reads it, so nothing about it goes on the board.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..shop.shared_memory import icon
from .definitions import MAX_GROUPS
from .texts import points_unit, tell, unit, value

# Constants
GAME_GAIN: int = 5
SUPPORT_GAIN: int = 3
""" Added for the groups of the last third of the ranking. """
GIFT_PART: int = 4
""" A group gives at most one part out of this many of what it has after a game, until the next one ends. """

TOPAZ: JsonDict = {**icon("topaz"), "bold": False, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "gold"}}}
""" The icon, right after an amount as the one of the sapphires, with no dot behind it. """


# Functions
def topaz_text(text: str) -> JsonDict:
	""" The text with the icon after each "Topaz" it holds, and in place of each "$T", which follows an amount.

	>>> topaz_text("Back")
	{'text': 'Back'}
	>>> topaz_text("Give Topaz") == {"text": "Give Topaz ", "extra": [TOPAZ]}
	True
	>>> topaz_text("5$T left") == {"text": "5", "extra": [TOPAZ, " left"]}
	True
	"""
	first, *others = text.replace("Topaz", "Topaz $T").split("$T")
	extra: list[JsonDict | str] = [part for other in others for part in (TOPAZ, other) if part]
	return {"text": first, **({"extra": extra} if extra else {})}


def write_topaz() -> None:
	write_gain()
	write_payment()
	write_conversion()


def write_gain() -> None:
	""" Write topaz/gain, which pays every group that played, once the points of the game are given. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/topaz"
	store: str = f"storage {ns}:competitive"
	players: str = f"@a[tag={ns}.competitive.player"
	write_function(f"{path}/gain", f"""
# The last third is one group out of 2 to 4, two out of 5 to 7, and so on, plus the ones tied with them
function {ns}:competitive/board/rank
execute store result score #ranked {ns}.competitive if data {store} temp.rows[]
scoreboard players operation #last_third {ns}.competitive = #ranked {ns}.competitive
scoreboard players add #last_third {ns}.competitive 1
scoreboard players operation #last_third {ns}.competitive /= #3 {ns}.data

scoreboard players set #threshold {ns}.competitive -1
scoreboard players operation #ranked {ns}.competitive -= #last_third {ns}.competitive
execute store result {store} temp.first int 1 run scoreboard players get #ranked {ns}.competitive
execute if score #last_third {ns}.competitive matches 1.. run function {path}/read_threshold with {store} temp
{chr(10).join(f"execute if entity {players},scores={{{ns}.competitive.group={group}}}] run function {path}/earn {{group:{group}}}" for group in range(1, MAX_GROUPS + 1))}
""")
	write_function(f"{path}/read_threshold", f"$execute store result score #threshold {ns}.competitive run data get {store} temp.rows[$(first)].points")
	write_function(f"{path}/earn", f"""
scoreboard players set #gain {ns}.competitive {GAME_GAIN}
$execute if score #group_$(group) {ns}.competitive.points <= #threshold {ns}.competitive run scoreboard players add #gain {ns}.competitive {SUPPORT_GAIN}
$scoreboard players operation #group_$(group) {ns}.competitive.topaz += #gain {ns}.competitive
$scoreboard players operation #group_$(group) {ns}.competitive.gift = #group_$(group) {ns}.competitive.topaz
$scoreboard players operation #group_$(group) {ns}.competitive.gift /= #{GIFT_PART} {ns}.data
$scoreboard players operation {players},scores={{{ns}.competitive.group=$(group)}}] {ns}.competitive.topaz = #gain {ns}.competitive
""")


def write_payment() -> None:
	""" Write topaz/read, which gives the #topaz of the player's group, what it can still #gift and the #price of its next point, then topaz/pay, which takes the #cost. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/topaz"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/read", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute store result {store} temp.group int 1 run scoreboard players get #group {ns}.competitive
function {path}/read_group with {store} temp
function {path}/price
""")
	write_function(f"{path}/read_group", f"""
$scoreboard players operation #topaz {ns}.competitive = #group_$(group) {ns}.competitive.topaz
$scoreboard players operation #bought {ns}.competitive = #group_$(group) {ns}.competitive.bought
$scoreboard players operation #gift {ns}.competitive = #group_$(group) {ns}.competitive.gift
""")
	write_function(f"{path}/price", f"""
# 1, 2, 4, 8, 12, 16, then 4 more each time
scoreboard players operation #price {ns}.competitive = #bought {ns}.competitive
execute if score #bought {ns}.competitive matches ..1 run return run scoreboard players add #price {ns}.competitive 1
scoreboard players remove #price {ns}.competitive 1
scoreboard players operation #price {ns}.competitive *= #4 {ns}.data
""")
	write_function(f"{path}/pay", f"""
function {path}/read
execute if score #topaz {ns}.competitive < #cost {ns}.competitive run return fail
scoreboard players operation #topaz {ns}.competitive -= #cost {ns}.competitive
return run function {path}/write_group with {store} temp
""")
	write_function(f"{path}/write_group", f"$scoreboard players operation #group_$(group) {ns}.competitive.topaz = #topaz {ns}.competitive\nreturn 1")


def write_conversion() -> None:
	""" Write topaz/convert_all, which turns the Topaz left into points, each one at the price of the shop. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/topaz"
	write_function(f"{path}/convert_all", "\n".join(
		f"execute if score #group_{group} {ns}.competitive.topaz matches 1.. run function {path}/convert {{group:{group}}}" for group in range(1, MAX_GROUPS + 1)
	))
	write_function(f"{path}/convert", f"""
$scoreboard players set #group {ns}.competitive $(group)
$function {path}/read_group {{group:$(group)}}
scoreboard players operation #had {ns}.competitive = #topaz {ns}.competitive
scoreboard players set #converted {ns}.competitive 0
function {path}/convert_point

$scoreboard players operation #group_$(group) {ns}.competitive.points += #converted {ns}.competitive
$scoreboard players operation #group_$(group) {ns}.competitive.converted = #converted {ns}.competitive
$scoreboard players operation #group_$(group) {ns}.competitive.topaz = #topaz {ns}.competitive
$scoreboard players operation #group_$(group) {ns}.competitive.bought = #bought {ns}.competitive
{points_unit(f"#converted {ns}.competitive")}
{tell(
	f"@a[tag=!detached,predicate={ns}:competitive/same_group]",
	["Il restait ", value("#had"), TOPAZ, " à votre groupe : +", value("#converted"), " ", unit()],
	["Your group had ", value("#had"), TOPAZ, " left: +", value("#converted"), " ", unit()],
)}
""")
	write_function(f"{path}/convert_point", f"""
function {path}/price
execute if score #topaz {ns}.competitive < #price {ns}.competitive run return 0
scoreboard players operation #topaz {ns}.competitive -= #price {ns}.competitive
scoreboard players add #bought {ns}.competitive 1
scoreboard players add #converted {ns}.competitive 1
function {path}/convert_point
""")

