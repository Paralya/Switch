""" What a game does to the groups under a curse or a blessing: who won and who lost, the points taken or multiplied, and what they read of it.

The outcome of a player is WON, HELD or LOST, and a group has the best one of its members who played.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ...shop.shared_memory import icon
from ..definitions import MAX_GROUPS
from ..scoring import LOSING_POINTS
from ..signs import on_signs
from ..texts import ATTACHED, as_macro, tell, value
from .common import group_name
from .definitions import BLESSING_PERCENT, EFFECT_GAMES, HEX_POINTS, THING, Thing

# Constants
HEX, BLESSING = THING["hex"], THING["blessing"]
MARK_HEIGHT: int = 12
""" Of the picture of an effect on the board, a letter being 7 high. """

LOST, HELD, WON = 0, 1, 2
""" No member on the winning side nor in the first half of the ranking, one in that half, and a victory. """

HURT, BROKEN, SPARED = 1, 2, 3
""" What a game did to a curse: points taken, broken by a victory, or nothing but one game less. """
MULTIPLIED, ENDED = 1, 2
""" What it did to a blessing. """


# Functions
def write_effects() -> None:
	write_outcomes()
	write_settle()
	write_report()
	write_marks()


def write_outcomes() -> None:
	""" Write objects/outcomes, run once the rule of the game gave its points, before the kills are added. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"
	players: str = f"@a[tag={ns}.competitive.player"
	outcome: str = f"{ns}.competitive.outcome"
	rank: str = f"{ns}.competitive.rank"
	groups: range = range(1, MAX_GROUPS + 1)
	write_function(f"{path}/outcomes", f"""
scoreboard players set {players}] {outcome} {LOST}
scoreboard players operation #half_place {ns}.competitive = #players {ns}.competitive
scoreboard players add #half_place {ns}.competitive 1
scoreboard players operation #half_place {ns}.competitive /= #2 {ns}.data
execute as {players},scores={{{rank}=1..}}] if score @s {rank} <= #half_place {ns}.competitive run scoreboard players set @s {outcome} {HELD}
scoreboard players set {players},scores={{{rank}=1}}] {outcome} {WON}

# Without a ranking, only a winner has more than the losing side
scoreboard players set {players},scores={{{rank}=0,{ns}.competitive.earned={LOSING_POINTS + 1}..}}] {outcome} {WON}

{chr(10).join(f"scoreboard players set #{result}_{group} {ns}.competitive 0" for result in ("hex_result", "bless_result") for group in groups)}
{chr(10).join(f"execute if entity {players},scores={{{ns}.competitive.group={group}}}] run function {path}/group_outcome {{group:{group}}}" for group in groups)}
""")
	write_function(f"{path}/group_outcome", f"""
$scoreboard players set #group_$(group) {outcome} {LOST}
$scoreboard players operation #group_$(group) {outcome} > {players},scores={{{ns}.competitive.group=$(group)}}] {outcome}

# A blessing ends at a defeat, before the points are multiplied
$execute if score #group_$(group) {ns}.competitive.blessed matches 1.. if score #group_$(group) {outcome} matches {LOST} run scoreboard players set #bless_result_$(group) {ns}.competitive {ENDED}
$execute if score #bless_result_$(group) {ns}.competitive matches {ENDED} run scoreboard players set #group_$(group) {ns}.competitive.blessed 0
""")
	write_function(f"{path}/multiply", f"""
# #factor is the percents that a player of the group $(group) is paid at
$execute unless score #group_$(group) {ns}.competitive.blessed matches 1.. run return 0
scoreboard players operation #factor {ns}.competitive *= #{BLESSING_PERCENT} {ns}.data
scoreboard players operation #factor {ns}.competitive /= #100 {ns}.data
""")


def write_settle() -> None:
	""" Write objects/settle, run once the points of a game are given. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"
	outcome: str = f"{ns}.competitive.outcome"
	hexed, blessed, points, lost = (f"#group_$(group) {ns}.competitive.{name}" for name in ("hexed", "blessed", "points", "lost"))
	hex_result: str = f"scoreboard players set #hex_result_$(group) {ns}.competitive"
	write_function(f"{path}/settle", "\n".join(
		f"execute if entity @a[tag={ns}.competitive.player,scores={{{ns}.competitive.group={group}}}] run function {path}/settle_group {{group:{group}}}"
		for group in range(1, MAX_GROUPS + 1)
	))
	write_function(f"{path}/settle_group", f"""
$execute if score {blessed} matches 1.. run scoreboard players set #bless_result_$(group) {ns}.competitive {MULTIPLIED}
$execute if score {blessed} matches 1.. run scoreboard players remove {blessed} 1
$execute if score {hexed} matches 1.. run function {path}/settle_hex {{group:$(group)}}
""")
	write_function(f"{path}/settle_hex", f"""
$scoreboard players remove {hexed} 1
$execute if score #group_$(group) {outcome} matches {WON} run scoreboard players set {hexed} 0
$execute if score #group_$(group) {outcome} matches {WON} run return run {hex_result} {BROKEN}
$execute if score #group_$(group) {outcome} matches {HELD} run return run {hex_result} {SPARED}

# The board has no room below 0
${hex_result} {HURT}
$scoreboard players operation {lost} += {points}
$scoreboard players remove {points} {HEX_POINTS}
$execute if score {points} matches ..-1 run scoreboard players set {points} 0
$scoreboard players operation {lost} -= {points}
""")


def write_report() -> None:
	""" Write objects/report, what a player reads of it after their points, and objects/tell_broken, which tells everyone of the curses broken. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"

	def lines(state: str, result: str, number: int, picture: JsonDict, fr: str, en: str) -> str:
		""" Both languages of a line said when #<result> is this number, followed by the games #<state> it still lasts. """
		over = tell("@s", *([picture, " ", {"text": text, "color": "gray"}] for text in (fr, en)))
		lasting = tell("@s", *(
			[picture, " ", {"text": f"{text}\n{left}", "color": "gray"}, value(f"#{state}")] for text, left in ((fr, "Parties restantes : "), (en, "Games left: "))
		))
		return "\n".join(
			f"execute if score #{result} {ns}.competitive matches {number} {test} score #{state} {ns}.competitive matches 1.. run {line}"
			for test, said in (("unless", over), ("if", lasting)) for line in said.splitlines()
		)

	write_function(f"{path}/report", f"""
function {path}/read
function {path}/read_results with storage {ns}:competitive temp
{lines("hexed", "hex_result", HURT, HEX.picture, f"Défaite : votre malédiction vous coûte {HEX_POINTS} points", f"Defeat: your curse costs you {HEX_POINTS} points")}
{lines("hexed", "hex_result", SPARED, HEX.picture, "Votre malédiction ne vous coûte rien cette fois", "Your curse costs you nothing this time")}
{lines("blessed", "bless_result", MULTIPLIED, BLESSING.picture, "Votre bénédiction fait compter vos points x1.5", "Your blessing makes your points count x1.5")}
{lines("blessed", "bless_result", ENDED, BLESSING.picture, "Défaite : votre bénédiction s'éteint", "Defeat: your blessing ends")}
""")
	write_function(f"{path}/read_results", "\n".join(
		f"$scoreboard players operation #{name} {ns}.competitive = #{name}_$(group) {ns}.competitive" for name in ("hex_result", "bless_result")
	))

	write_function(f"{path}/tell_broken", "\n".join(
		f"execute if score #hex_result_{group} {ns}.competitive matches {BROKEN} run function {path}/tell_broken_group {{group:{group}}}" for group in range(1, MAX_GROUPS + 1)
	))
	write_function(f"{path}/tell_broken_group", f"""
$data modify storage {ns}:competitive temp.victim set from storage {ns}:competitive groups.$(group)
{tell(
	ATTACHED,
	[HEX.picture, " ", group_name("temp.victim", "fr"), " gagne et brise sa malédiction"],
	[HEX.picture, " ", group_name("temp.victim", "en"), " wins and breaks its curse"],
)}
""")


def write_marks() -> None:
	""" Write objects/marks: temp.row.marks is what the board shows beside the points of the group $(group), a picture and a word per effect, then the games it still lasts. """
	ns: str = Mem.ctx.project_id
	marks: str = f"data modify storage {ns}:competitive temp.row.marks"

	def mark(state: str, thing: Thing, games: int, **words: str) -> str:
		texts: dict[str, list[object]] = {lang: ["", icon(thing.item, MARK_HEIGHT), {"text": f" {word} {games}   ", "color": thing.color}] for lang, word in words.items()}
		return as_macro(on_signs(f"execute if score #group_$(group) {ns}.competitive.{state} matches {games} run {marks} append value TEXT", **texts))

	write_function(f"{ns}:competitive/objects/marks", "\n".join((
		f'{marks} set value [{{text:""}}]',
		*(mark("hexed", HEX, games, fr="Maudit", en="Cursed") for games in range(1, EFFECT_GAMES + 1)),
		*(mark("blessed", BLESSING, games, fr="Béni", en="Blessed") for games in range(1, EFFECT_GAMES + 1)),
	)))

