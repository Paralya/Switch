""" The Topaz a group gives to another, as long as the ranking shows. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..definitions import MAX_GROUPS, Trigger
from ..texts import LANGS, button, dialog, tell, value, write_dialog
from ..topaz import GIFT_PART, TOPAZ, topaz_text
from .common import guard, refuse

# Constants
GIFTS: tuple[int, ...] = (1, 2, 3, 5, 10, 20)


# Functions
def write_gifts() -> None:
	""" Write shop/choose_amount, the last page of a gift, and shop/give. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/shop"
	store: str = f"storage {ns}:competitive"
	value_score: str = f"#value {ns}.competitive"
	back: dict[str, JsonDict] = {lang: button(label, Trigger.CHOOSE_RECEIVER) for lang, label in (("fr", "Retour"), ("en", "Back"))}
	frozen: str = refuse(f"if score #hidden {ns}.competitive matches 1", "frozen")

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

	# Each amount has its trigger in storage temp.gift, with the names of the group
	write_function(f"{path}/show_amounts", f"""
function {ns}:competitive/topaz/read
execute store result {store} temp.receiver int 1 run scoreboard players get #receiver {ns}.competitive
function {path}/read_receiver with {store} temp
execute store result {store} temp.gift.left int 1 run scoreboard players get #gift {ns}.competitive
{chr(10).join(f'data modify {store} temp.gift.color_{rank} set value "dark_gray"{chr(10)}execute if score #gift {ns}.competitive matches {amount}.. run data modify {store} temp.gift.color_{rank} set value "white"' for rank, amount in enumerate(GIFTS))}
scoreboard players operation #trigger {ns}.competitive = #receiver {ns}.competitive
scoreboard players operation #trigger {ns}.competitive *= #10 {ns}.data
scoreboard players add #trigger {ns}.competitive {Trigger.GIVE}
{chr(10).join(f"execute store result {store} temp.gift.trigger_{rank} int 1 run scoreboard players get #trigger {ns}.competitive{chr(10)}scoreboard players add #trigger {ns}.competitive 1" for rank in range(len(GIFTS)))}
function {ns}:competitive/dialog/amounts/main
""")
	write_function(f"{path}/read_receiver", f"$data modify {store} temp.gift set from {store} groups.$(receiver)")
	amounts: list[JsonDict] = [button({"text": str(amount), "color": f"$(color_{rank})", "extra": [TOPAZ]}, f"$(trigger_{rank})", width=70) for rank, amount in enumerate(GIFTS)]
	write_dialog(
		"amounts",
		fr=dialog(topaz_text("Donner des Topaz"), [f"Au groupe $(fr). Un groupe donne au plus {100 // GIFT_PART} % de ce qu'il a entre deux parties.", topaz_text("Le vôtre peut encore donner $(left) Topaz.")], amounts, 3, back["fr"]),
		en=dialog(topaz_text("Give Topaz"), [f"To the group $(en). A group gives at most {100 // GIFT_PART}% of what it has between two games.", topaz_text("Yours can still give $(left) Topaz.")], amounts, 3, back["en"]),
		source="temp.gift", fill=f"function {path}/add_notice",
	)

	write_function(f"{path}/give", f"""
{guard()}
{frozen}
scoreboard players remove {value_score} {Trigger.GIVE}
scoreboard players operation #receiver {ns}.competitive = {value_score}
scoreboard players operation #receiver {ns}.competitive /= #10 {ns}.data
scoreboard players operation {value_score} %= #10 {ns}.data
execute unless score #receiver {ns}.competitive matches 1..{MAX_GROUPS} run return fail
execute if score #receiver {ns}.competitive = @s {ns}.competitive.group run return fail
execute if score {value_score} matches {len(GIFTS)}.. run return fail
execute store result {store} temp.receiver int 1 run scoreboard players get #receiver {ns}.competitive
function {path}/give_to with {store} temp
""")
	sold: str = "\n".join(f"execute if score {value_score} matches {rank} run scoreboard players set #cost {ns}.competitive {amount}" for rank, amount in enumerate(GIFTS))
	receiver, giver = (
		{lang: {"nbt": f"temp.{name}.{lang}", "storage": f"{ns}:competitive", "interpret": True, "color": "yellow"} for lang in LANGS}
		for name in ("gift", "giver")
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
$data modify {store} temp.gift set from {store} groups.$(receiver)
function {path}/read_giver with {store} temp
{tell(
	members,
	[{"selector": "@s", "color": "yellow"}, " donne ", value("#cost"), TOPAZ, " au groupe ", receiver["fr"], ". Il en reste ", value("#topaz"), TOPAZ, "."],
	[{"selector": "@s", "color": "yellow"}, " gives ", value("#cost"), TOPAZ, " to the group ", receiver["en"], ". ", value("#topaz"), TOPAZ, " left."],
)}
$scoreboard players set #group {ns}.competitive $(receiver)
{tell(
	members,
	["Le groupe ", giver["fr"], " vous donne ", value("#cost"), TOPAZ, "."],
	["The group ", giver["en"], " gives you ", value("#cost"), TOPAZ, "."],
)}
execute as {members} at @s run playsound minecraft:block.amethyst_block.chime ambient @s ~ ~ ~ 1 1.6
function {path}/show_amounts
""")
	write_function(f"{path}/read_giver", f"""
$data modify {store} temp.giver set from {store} groups.$(group)
$scoreboard players operation #group_$(group) {ns}.competitive.gift -= #cost {ns}.competitive
""")

