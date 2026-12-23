""" The Topaz a group gives to another, as long as the ranking shows. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..definitions import MAX_GROUPS, Trigger
from ..history import note
from ..texts import LANGS, LIGHT_RED, button, dialog, tell, value, write_dialog
from ..topaz import GIFT_PART, TOPAZ, topaz_text
from .common import guard, refuse, tell_members

# Constants
GIFTS: tuple[int, ...] = (1, 2, 3, 5, 10, 20)


# Functions
def write_gifts() -> None:
	write_receivers()
	write_amounts()
	write_give()


def write_receivers() -> None:
	""" Write shop/choose_receiver, the page that tells the rule of the gifts, whose buttons lead to shop/choose_amount. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	value_score: str = f"#value {ns}.competitive"
	back: dict[str, JsonDict] = {lang: button(label, Trigger.SHOP) for lang, label in (("fr", "Retour"), ("en", "Back"))}
	frozen: str = refuse(f"if score #hidden {ns}.competitive matches 1", "frozen")
	write_dialog(
		"choose_receiver", source="temp.gift",
		fr=dialog(topaz_text("Donner des Topaz"), [
			f"Un groupe peut donner jusqu'à {100 // GIFT_PART}% de ce qu'il possède entre deux parties", topaz_text("Il vous reste $(left)$T à donner. À qui ?"),
		], [], 2, back["fr"]),
		en=dialog(topaz_text("Give Topaz"), [
			f"A group can give up to {100 // GIFT_PART}% of what it has between two games", topaz_text("You have $(left)$T left to give. To whom?"),
		], [], 2, back["en"]),
		fill=f'function {ns}:competitive/dialog/players/list_others {{color:"yellow",base:{Trigger.GIVE_TO}}}',
	)
	write_function(f"{path}/choose_receiver", f"""
{guard()}
{frozen}
function {ns}:competitive/dialog/players/count_others
{refuse(f"if score #others {ns}.competitive matches 0", "away")}
function {ns}:competitive/topaz/read
execute store result {store} temp.gift.left int 1 run scoreboard players get #gift {ns}.competitive
function {ns}:competitive/dialog/choose_receiver/main
""")

	write_function(f"{path}/choose_amount", f"""
{guard()}
{frozen}
scoreboard players remove {value_score} {Trigger.GIVE_TO}
execute store result {store} temp.id int 1 run scoreboard players get {value_score}
scoreboard players set #receiver {ns}.competitive 0
function {path}/find_receiver with {store} temp
{refuse(f"if score #receiver {ns}.competitive matches 0", "away")}
function {path}/show_amounts
""")
	write_function(f"{path}/find_receiver", f"$execute store result score #receiver {ns}.competitive run data get {store} members[{{id:$(id)}}].group")


def write_amounts() -> None:
	""" Write shop/show_amounts, whose buttons are the amounts for the group #receiver, each with its trigger in storage temp.gift. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/show_amounts", f"""
function {ns}:competitive/topaz/read
execute store result {store} temp.receiver int 1 run scoreboard players get #receiver {ns}.competitive
function {path}/read_receiver with {store} temp
execute store result {store} temp.gift.left int 1 run scoreboard players get #gift {ns}.competitive
{chr(10).join(f'data modify {store} temp.gift.color_{rank} set value "{LIGHT_RED}"{chr(10)}execute if score #gift {ns}.competitive matches {amount}.. run data modify {store} temp.gift.color_{rank} set value "white"' for rank, amount in enumerate(GIFTS))}
scoreboard players operation #trigger {ns}.competitive = #receiver {ns}.competitive
scoreboard players operation #trigger {ns}.competitive *= #10 {ns}.data
scoreboard players add #trigger {ns}.competitive {Trigger.GIVE}
{chr(10).join(f"execute store result {store} temp.gift.trigger_{rank} int 1 run scoreboard players get #trigger {ns}.competitive{chr(10)}scoreboard players add #trigger {ns}.competitive 1" for rank in range(len(GIFTS)))}
function {ns}:competitive/dialog/amounts/main
""")
	write_function(f"{path}/read_receiver", f"$data modify {store} temp.gift set from {store} groups.$(receiver)")
	amounts: list[JsonDict] = [button({"text": str(amount), "color": f"$(color_{rank})", "extra": [TOPAZ]}, f"$(trigger_{rank})", width=70) for rank, amount in enumerate(GIFTS)]
	back: dict[str, JsonDict] = {lang: button(label, Trigger.CHOOSE_RECEIVER) for lang, label in (("fr", "Retour"), ("en", "Back"))}
	write_dialog(
		"amounts",
		fr=dialog(topaz_text("Donner des Topaz"), [topaz_text("Combien pour $(fr) ? Il vous reste $(left)$T à donner")], amounts, 3, back["fr"]),
		en=dialog(topaz_text("Give Topaz"), [topaz_text("How many for $(en)? You have $(left)$T left to give")], amounts, 3, back["en"]),
		source="temp.gift", fill=f"function {path}/add_notice",
	)


def write_give() -> None:
	""" Write shop/give, for the group and the amount read from the trigger. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	value_score: str = f"#value {ns}.competitive"
	write_function(f"{path}/give", f"""
{guard()}
{refuse(f"if score #hidden {ns}.competitive matches 1", "frozen")}
scoreboard players remove {value_score} {Trigger.GIVE}
scoreboard players operation #receiver {ns}.competitive = {value_score}
scoreboard players operation #receiver {ns}.competitive /= #10 {ns}.data
scoreboard players operation {value_score} %= #10 {ns}.data
execute unless score #receiver {ns}.competitive matches 1..{MAX_GROUPS} run return fail
{refuse(f"if score #receiver {ns}.competitive = @s {ns}.competitive.group", "own")}
execute if score {value_score} matches {len(GIFTS)}.. run return fail
execute store result {store} temp.receiver int 1 run scoreboard players get #receiver {ns}.competitive
function {path}/give_to with {store} temp
""")

	sold: str = "\n".join(f"execute if score {value_score} matches {rank} run scoreboard players set #cost {ns}.competitive {amount}" for rank, amount in enumerate(GIFTS))
	receiver, giver = (
		{lang: {"nbt": f"temp.{name}.label_{lang}", "storage": f"{ns}:competitive", "interpret": True} for lang in LANGS} for name in ("aimed", "giver")
	)
	members: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	write_function(f"{path}/give_to", f"""
$execute unless data {store} members[{{group:$(receiver)}}] run return fail
{sold}
function {ns}:competitive/topaz/read
execute if score #cost {ns}.competitive > #gift {ns}.competitive run function {path}/notice/limit
execute if score #cost {ns}.competitive > #gift {ns}.competitive run return run function {path}/show_amounts
execute store success score #paid {ns}.competitive run function {ns}:competitive/topaz/pay
execute if score #paid {ns}.competitive matches 0 run function {path}/notice/poor
execute if score #paid {ns}.competitive matches 0 run return run function {path}/show_amounts
$scoreboard players operation #group_$(receiver) {ns}.competitive.topaz += #cost {ns}.competitive
$data modify {store} temp.aimed set from {store} groups.$(receiver)
function {path}/read_giver with {store} temp
{note("gift", aimed=True, amount="#cost")}
{tell_members(["donne ", value("#cost"), TOPAZ, " à ", receiver["fr"]], ["gives ", value("#cost"), TOPAZ, " to ", receiver["en"]])}
$scoreboard players set #group {ns}.competitive $(receiver)
{tell(members, [giver["fr"], " vous donne ", value("#cost"), TOPAZ], [giver["en"], " gives you ", value("#cost"), TOPAZ])}
execute as {members} at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 0.5 1.4
function {path}/show_amounts
""")
	write_function(f"{path}/read_giver", f"""
$data modify {store} temp.giver set from {store} groups.$(group)
$scoreboard players operation #group_$(group) {ns}.competitive.gift -= #cost {ns}.competitive
""")

