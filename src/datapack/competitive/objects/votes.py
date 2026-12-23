""" What changes a vote, told only to the group that uses it: the goods of the shop, and the immunity.

The score of #<key>_<slot> {ns}.competitive is the group that used a thing on a game, 0 when nobody did.
"""
# Imports
from stewbeet import Mem, write_function

from ..definitions import Trigger
from ..texts import LANGS
from ..vote import SLOTS
from .common import play_guard, refuse, tell_group, use
from .definitions import THING, Thing

# Constants
BONUSES: dict[str, int] = {"double": 1, "triple": 2}
""" Votes each of them adds to the one of its player. """

ON_GAMES: dict[str, Trigger] = {"boost": Trigger.BOOST, "halve": Trigger.HALVE, "immunity": Trigger.PROTECT}
""" The things aimed at a game, with the trigger its number in the vote is added to. """


# Functions
def write_votes() -> None:
	for key, extra in BONUSES.items():
		write_bonus(THING[key], extra)
	for key, trigger in ON_GAMES.items():
		write_on_game(THING[key], trigger)
	write_read_game()
	write_curse(THING["curse"])


def write_bonus(thing: Thing, extra: int) -> None:
	""" Write objects/use_<key>, which adds votes to the one of the player running it. """
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:competitive/objects/use_{thing.key}", f"""
{play_guard(thing)}
{refuse(f"if score @s {ns}.competitive.extra matches 1..", "strengthened")}
scoreboard players set @s {ns}.competitive.extra {extra}
{use(thing, refund=True)}
{tell_group(thing)}
""")


def write_on_game(thing: Thing, trigger: Trigger) -> None:
	""" Write objects/use_<key>, for the game read from the trigger. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects/use_{thing.key}"
	temp: str = f"storage {ns}:competitive temp"
	value_score: str = f"#value {ns}.competitive"

	# One game at least stays in the vote
	open_games: str = f"#open_games {ns}.competitive"
	keep_one: str = "\n".join((
		f"scoreboard players operation {open_games} = #vote_slots {ns}.data",
		*(f"execute if score #{thing.key}_{slot} {ns}.competitive matches 1.. run scoreboard players remove {open_games} 1" for slot in range(1, SLOTS + 1)),
		refuse(f"if score {open_games} matches ..1", "last_game"),
	))
	write_function(path, f"""
{play_guard(thing)}
scoreboard players remove {value_score} {trigger}
execute if score {value_score} > #vote_slots {ns}.data run return fail
{keep_one if thing.key == "immunity" else ""}
execute store result {temp}.slot int 1 run scoreboard players get {value_score}
execute store result {temp}.index int 1 run scoreboard players remove {value_score} 1
function {path}_slot with {temp}
""")
	taken: str = f"#taken {ns}.competitive"
	write_function(f"{path}_slot", f"""
$scoreboard players operation {taken} = #{thing.key}_$(slot) {ns}.competitive
{refuse(f"if score {taken} matches 1..", thing.key)}
$scoreboard players operation #{thing.key}_$(slot) {ns}.competitive = @s {ns}.competitive.group
function {ns}:competitive/objects/read_game with {temp}
{use(thing, aimed=True, refund=True)}
{tell_group(thing)}
""")


def write_read_game() -> None:
	""" Write objects/read_game, which gives the game $(index) of the vote in storage temp.aimed. """
	ns: str = Mem.ctx.project_id
	temp: str = f"storage {ns}:competitive temp"
	write_function(f"{ns}:competitive/objects/read_game", f"""
$data modify {temp}.game set from storage {ns}:main selections[$(index)]
data modify {temp}.aimed set value {{color:"yellow"}}
{chr(10).join(f"data modify {temp}.aimed.{lang} set from {temp}.game.display_name_{lang}.text" for lang in LANGS)}
""")


def write_curse(thing: Thing) -> None:
	""" Write objects/use_curse, for the player read from the trigger. They are not told, nor is their group, whose members cannot aim at them. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects"
	temp: str = f"storage {ns}:competitive temp"
	victim: str = f"@a[tag={ns}.competitive.victim"
	write_function(f"{path}/use_{thing.key}", f"""
{play_guard(thing)}
scoreboard players remove #value {ns}.competitive {Trigger.CURSE}
tag @a remove {ns}.competitive.victim
execute as @a[tag=!detached,scores={{{ns}.competitive.group=1..}}] if score @s {ns}.id = #value {ns}.competitive run tag @s add {ns}.competitive.victim
{refuse(f"unless entity {victim}]", "away")}
{refuse(f"if score @s {ns}.competitive.group = {victim},limit=1] {ns}.competitive.group", "teammate")}
{refuse(f"if entity {victim},scores={{{ns}.competitive.cursed=1}}]", "cursed")}
scoreboard players set {victim}] {ns}.competitive.cursed 1
execute as {victim}] run function {path}/read_player
{use(thing, aimed=True, refund=True)}
{tell_group(thing)}
""")
	write_function(f"{path}/read_player", f"""
# As a player: storage temp.aimed
function {ns}:competitive/name
execute store result {temp}.aimed_group int 1 run scoreboard players get @s {ns}.competitive.group
data modify {temp}.aimed set value {{}}
data modify {temp}.aimed.fr set from {temp}.name
data modify {temp}.aimed.en set from {temp}.name
function {path}/read_player_color with {temp}
""")
	write_function(f"{path}/read_player_color", f"$data modify {temp}.aimed.color set from storage {ns}:competitive groups.$(aimed_group).color")

