""" Requests to join a group that already has members, any of whom can accept or refuse.

A player has one request at a time, for the group {ns}.competitive.ask, until an answer or the end of {ns}.competitive.ask_ticks.
A group that refused a player gets no other request from them, so nobody can flood its chat.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from .definitions import Trigger
from .texts import ATTACHED, chat_button, per_lang, tell

# Constants
REQUEST_TICKS: int = 400


# Functions
def write_requests() -> None:
	write_ask()
	write_answers()


def write_ask() -> None:
	""" Write request/ask (as a player, for the group #group), and what ends a request without an answer. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/request"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/ask", f"""
execute if score @s {ns}.competitive.ask matches 1.. run return run function {ns}:competitive/banners/deny
execute store result {store} temp.id int 1 run scoreboard players get @s {ns}.id
execute store result {store} temp.group int 1 run scoreboard players get #group {ns}.competitive
scoreboard players set #refused {ns}.competitive 0
function {path}/find_refusal with {store} temp
execute if score #refused {ns}.competitive matches 1.. run return run function {path}/already_refused

scoreboard players operation @s {ns}.competitive.ask = #group {ns}.competitive
scoreboard players set @s {ns}.competitive.ask_ticks {REQUEST_TICKS}
function {ns}:competitive/name
{chr(10).join(
	f"scoreboard players operation #trigger {ns}.competitive = @s {ns}.id\n"
	f"execute store result {store} temp.{name} int 1 run scoreboard players add #trigger {ns}.competitive {trigger}"
	for name, trigger in (("accept", Trigger.ACCEPT), ("refuse", Trigger.REFUSE))
)}
function {path}/send with {store} temp
playsound block.note_block.bell ambient @s
function {ns}:competitive/banners/draw
""")
	write_function(f"{path}/find_refusal", f"$execute if data {store} refusals[{{id:$(id),group:$(group)}}] run scoreboard players set #refused {ns}.competitive 1")
	write_function(f"{path}/already_refused", f"""
{bar("Ce groupe a déjà refusé votre demande", "This group already refused your request")}
function {ns}:competitive/banners/deny
""")

	head: JsonDict = {"object": "player", "player": {"name": "$(name)"}}
	name: JsonDict = {"text": " $(name)", "color": "yellow"}
	message: str = tell(
		f"@a[tag=!detached,predicate={ns}:competitive/same_group]",
		[head, name, " demande à rejoindre votre groupe. ", chat_button("Accepter", "$(accept)", "Faire entrer ce joueur"), " ", chat_button("Refuser", "$(refuse)", "Ce joueur ne pourra plus demander", "red")],
		[head, name, " asks to join your group. ", chat_button("Accept", "$(accept)", "Let this player in"), " ", chat_button("Refuse", "$(refuse)", "This player will not be able to ask again", "red")],
	)
	write_function(f"{path}/send", "\n".join((
		*(f"${line}" for line in message.splitlines()),
		f"execute as @a[tag=!detached,predicate={ns}:competitive/same_group] at @s run playsound block.note_block.bell ambient @s",
	)))

	write_function(f"{path}/wait", f"""
scoreboard players remove @s {ns}.competitive.ask_ticks 1
execute if score @s {ns}.competitive.ask_ticks matches 1.. run return 0
{bar("Personne n'a répondu à votre demande", "Nobody answered your request")}
function {path}/end
""")
	write_function(f"{path}/end", f"""
scoreboard players reset @s {ns}.competitive.ask
scoreboard players reset @s {ns}.competitive.ask_ticks
function {ns}:competitive/banners/draw
""")


def write_answers() -> None:
	""" Write request/accept and request/refuse, run by a member with the {ns}.id of the player added to #value. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/request"
	store: str = f"storage {ns}:competitive"
	own_group: str = f"""
execute unless score #state {ns}.competitive matches 1 run return fail
execute unless score @s {ns}.competitive.group matches 1.. run return fail
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
"""

	def asker(action: str) -> str:
		return f"""
scoreboard players set #found {ns}.competitive 0
execute as {ATTACHED} if score @s {ns}.id = #value {ns}.competitive if score @s {ns}.competitive.ask = #group {ns}.competitive run function {path}/{action}
execute if score #found {ns}.competitive matches 0 run function {path}/expired
"""

	write_function(f"{path}/accept", f"""
scoreboard players remove #value {ns}.competitive {Trigger.ACCEPT}
{own_group}
function {ns}:competitive/group/count
execute if score #members {ns}.competitive >= #size {ns}.competitive run return run function {path}/full
{asker("welcome")}
""")
	write_function(f"{path}/refuse", f"""
scoreboard players remove #value {ns}.competitive {Trigger.REFUSE}
{own_group}
{asker("turn_down")}
""")
	write_function(f"{path}/full", bar("Votre groupe est déjà complet", "Your group is already full"))
	write_function(f"{path}/expired", bar("Cette demande n'est plus en attente", "This request is no longer waiting"))

	joined: str = tell(f"@a[tag=!detached,predicate={ns}:competitive/same_group]", [{"selector": "@s", "color": "yellow"}, " rejoint votre groupe."], [{"selector": "@s", "color": "yellow"}, " joins your group."])
	write_function(f"{path}/welcome", f"""
scoreboard players set #found {ns}.competitive 1
function {ns}:competitive/group/move
{joined}
execute as @a[tag=!detached,predicate={ns}:competitive/same_group] at @s run playsound entity.player.levelup ambient @s ~ ~ ~ 0.6 1.4
function {ns}:competitive/banners/refresh
""")
	write_function(f"{path}/turn_down", f"""
scoreboard players set #found {ns}.competitive 1
data modify {store} temp.refusal set value {{}}
execute store result {store} temp.refusal.id int 1 run scoreboard players get @s {ns}.id
execute store result {store} temp.refusal.group int 1 run scoreboard players get #group {ns}.competitive
data modify {store} refusals append from {store} temp.refusal
{tell("@s", ["Votre demande est refusée."], ["Your request is refused."])}
execute at @s run function {ns}:competitive/banners/deny
function {path}/end
""")


def bar(fr: str, en: str) -> str:
	""" A line above the hotbar of the player, each replacing the last one, which clicks repeated cannot pile up. """
	return per_lang("title @s actionbar TEXT", **{lang: {"text": text, "color": "red"} for lang, text in (("fr", fr), ("en", en))})

