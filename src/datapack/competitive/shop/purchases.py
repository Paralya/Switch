""" What a group buys: a point at any time, and what changes the vote in progress. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..definitions import Trigger
from ..texts import LANGS
from .common import BONUSES, EFFECTS, announce, buy, guard, pay, refuse


# Functions
def write_points() -> None:
	""" Write shop/buy_point. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	set_cost: str = f"function {ns}:competitive/topaz/read\nscoreboard players operation #cost {ns}.competitive = #price {ns}.competitive"
	write_function(f"{path}/buy_point", f"""
{guard()}
{pay(set_cost)}
function {path}/add_point with storage {ns}:competitive temp
{announce(["achète 1 point"], ["buys 1 point"])}
""")
	write_function(f"{path}/add_point", f"""
$scoreboard players add #group_$(group) {ns}.competitive.points 1
$scoreboard players add #group_$(group) {ns}.competitive.bought 1
""")


def write_vote_goods() -> None:
	""" Write what changes the vote in progress: shop/buy_<bonus>, shop/<effect> and shop/curse. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	value_score: str = f"#value {ns}.competitive"
	first: str = f"{guard()}\nfunction {path}/is_voting\n{refuse(f'if score #voting {ns}.competitive matches 0', 'closed')}"

	for bonus in BONUSES:
		write_function(f"{path}/buy_{bonus.name}", f"""
{first}
{refuse(f"if score @s {ns}.competitive.extra matches 1..", "strengthened")}
{buy(bonus.name)}
scoreboard players set @s {ns}.competitive.extra {bonus.extra}
{announce([f"achète {bonus.fr}"], [f"buys {bonus.en}"])}
""")

	for effect in EFFECTS:
		write_function(f"{path}/{effect.name}", f"""
{first}
scoreboard players remove {value_score} {effect.trigger}
execute store result {store} temp.slot int 1 run scoreboard players get {value_score}
execute if score {value_score} > #vote_slots {ns}.data run return fail
function {path}/{effect.name}_slot with {store} temp
""")
		game: dict[str, JsonDict] = {lang: {"nbt": f"selections[-1].display_name_{lang}", "storage": f"{ns}:competitive", "interpret": True} for lang in LANGS}
		write_function(f"{path}/{effect.name}_slot", f"""
$scoreboard players operation #taken {ns}.competitive = #{effect.name}_$(slot) {ns}.competitive
{refuse(f"if score #taken {ns}.competitive matches 1", effect.notice)}
{buy(effect.name)}
$scoreboard players set #{effect.name}_$(slot) {ns}.competitive 1
scoreboard players remove {value_score} 1
execute store result {store} temp.index int 1 run scoreboard players get {value_score}
function {path}/read_game with {store} temp
{announce([effect.fr, game["fr"]], [effect.en, game["en"]])}
""")
	write_function(f"{path}/read_game", f"data modify {store} selections set value []\n$data modify {store} selections append from storage {ns}:main selections[$(index)]")

	# /shop/curse: the victim is not told, and nobody of their group can target them, which would tell them they already are
	write_function(f"{path}/curse", f"""
{first}
scoreboard players remove {value_score} {Trigger.CURSE}
tag @a remove {ns}.competitive.victim
execute as @a[tag=!detached,scores={{{ns}.competitive.group=1..}}] if score @s {ns}.id = {value_score} run tag @s add {ns}.competitive.victim
{refuse(f"unless entity @a[tag={ns}.competitive.victim]", "away")}
execute if score @s {ns}.competitive.group = @p[tag={ns}.competitive.victim] {ns}.competitive.group run return fail
{refuse(f"if entity @a[tag={ns}.competitive.victim,scores={{{ns}.competitive.cursed=1}}]", "cursed")}
{buy("curse")}
scoreboard players set @a[tag={ns}.competitive.victim] {ns}.competitive.cursed 1
{announce(
	["rend négatif le vote de ", {"selector": f"@a[tag={ns}.competitive.victim]", "color": "red"}],
	["turns the vote of ", {"selector": f"@a[tag={ns}.competitive.victim]", "color": "red"}, " negative"],
)}
""")

