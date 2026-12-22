""" The vote of a session: some games drawn among the ones allowed, plus a random one, on the map between two games.

It fills the "selections" of the engine and is its round 3, so the count of the votes, the tie break and the launch are the engine's.
The list of the games is said once, and a player asks for it again to see where the votes stand: above the hotbar, they read the time left and their own vote.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..engine.translations import vote_option
from .definitions import Trigger
from .texts import ATTACHED, LANGS, chat_button, dumps, per_lang, value
from .topaz import TOPAZ

# Constants
VOTE_ROUND: int = 3
""" Value of #vote_round {ns}.data during this vote. """
SLOTS: int = 8

BAR_TICKS: int = 10
""" Between two updates of the line above the hotbar. """

RANDOM_LORE: dict[str, tuple[str, str]] = {
	"fr": ("Aléatoire", "Un jeu tiré au hasard parmi ceux\nqui ne sont pas proposés"),
	"en": ("Random", "A game drawn at random among\nthe ones not offered"),
}


# Functions
def write_vote() -> None:
	write_draw()
	write_message()
	write_tick()
	write_bar()
	write_weigh()


def write_draw() -> None:
	""" Write vote/start, which draws the games and opens the vote. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/vote"
	store: str = f"storage {ns}:competitive"
	vote_reset: str = "\n".join(f"scoreboard players set #vote_game_{i} {ns}.data 0" for i in range(1, SLOTS + 1))
	write_function(f"{path}/start", f"""
# Every game the settings allow for this number of players, but the last one played unless no other is left
execute store result score #player_count {ns}.data if entity @a[tag=!detached]
data modify {store} temp.entries set from {store} entries
data modify {store} temp.pool set value []
function {path}/filter with {store} temp.entries[0]
execute unless data {store} temp.pool[0] if data {store} last run return run function {path}/start_again

# The random slot is one more game of the same draw, under another name
data modify storage {ns}:main selections set value []
scoreboard players operation #draws {ns}.competitive = #options {ns}.competitive
function {path}/draw
execute store result score #offered {ns}.competitive if data storage {ns}:main selections[]
scoreboard players set #draws {ns}.competitive 1
function {path}/draw
execute store result score #vote_slots {ns}.data if data storage {ns}:main selections[]
execute if score #vote_slots {ns}.data > #offered {ns}.competitive run function {path}/hide_random

# One vote in two is anonymous
scoreboard players operation #anonymous {ns}.competitive = #game {ns}.competitive
scoreboard players operation #anonymous {ns}.competitive %= #2 {ns}.data

scoreboard players set #vote_round {ns}.data {VOTE_ROUND}
scoreboard players set #reveal {ns}.competitive 0
{vote_reset}
scoreboard players reset * {ns}.competitive.extra
scoreboard players reset * {ns}.competitive.cursed
{chr(10).join(f"scoreboard players set #{effect}_{slot} {ns}.competitive 0" for effect in ("boost", "halve") for slot in range(1, SLOTS + 1))}
scoreboard players set @a {ns}.trigger.game_vote 0
scoreboard players operation #voting_timer {ns}.data = #vote {ns}.competitive
scoreboard players operation #voting_timer {ns}.data *= #20 {ns}.data
execute if score #vote_slots {ns}.data matches 0 run scoreboard players set #voting_timer {ns}.data 100
execute if score #vote_slots {ns}.data matches 1.. as @a[tag=!detached] run function {ns}:engine/voting_time/message
execute as @a[tag=!detached] at @s run playsound block.note_block.pling ambient @s
""")
	write_function(f"{path}/start_again", f"data remove {store} last\nfunction {path}/start")
	write_function(f"{path}/filter", f"""
scoreboard players set #keep {ns}.data 1
$execute if data {store} config.off.$(key) run scoreboard players set #keep {ns}.data 0
$execute if data {store} {{last:"$(key)"}} run scoreboard players set #keep {ns}.data 0
$execute unless score #player_count {ns}.data matches $(min_players)..$(max_players) run scoreboard players set #keep {ns}.data 0
execute if score #keep {ns}.data matches 1 run data modify {store} temp.pool append from {store} temp.entries[0]

data remove {store} temp.entries[0]
execute if data {store} temp.entries[0] run function {path}/filter with {store} temp.entries[0]
""")
	write_function(f"{path}/draw", f"""
execute store result score #modulo_rand {ns}.data if data {store} temp.pool[]
execute if score #modulo_rand {ns}.data matches 0 run return 0
function {ns}:utils/get_random/main
execute store result {store} temp.rank int 1 run scoreboard players get #random {ns}.data
function {path}/take with {store} temp

scoreboard players remove #draws {ns}.competitive 1
execute if score #draws {ns}.competitive matches 1.. run function {path}/draw
""")
	write_function(f"{path}/take", f"""
$data modify storage {ns}:main selections append from {store} temp.pool[$(rank)]
$data remove {store} temp.pool[$(rank)]
""")
	write_function(f"{path}/hide_random", "\n".join(line for lang, (name, lore) in RANDOM_LORE.items() for line in (
		f"data modify storage {ns}:main selections[-1].display_name_{lang} set value " + dumps({"text": name, "color": "yellow"}),
		f"data modify storage {ns}:main selections[-1].lore_{lang} set value " + dumps(["", {"text": f"[{name}]\n", "color": "yellow"}, {"text": lore}]),
	)))


def write_message() -> None:
	""" Write vote/message, the list of the games as a player sees it, with the names of the voters when the vote is open, and vote/show, which asks for it. """
	ns: str = Mem.ctx.project_id
	badge: JsonDict = {"nbt": "Paralya", "storage": f"{ns}:main", "interpret": True}
	factor: JsonDict = {"nbt": "factor", "storage": f"{ns}:competitive", "interpret": True, "color": "gold"}
	headers: dict[str, tuple[str, str, str, str]] = {
		"fr": (" Votez pour la partie ", " (vote ouvert)", " (vote anonyme)", ". Points x"),
		"en": (" Vote for game ", " (open vote)", " (anonymous vote)", ". Points x"),
	}

	lines: list[str] = [
		f"scoreboard players operation #next_game {ns}.competitive = #game {ns}.competitive",
		f"scoreboard players add #next_game {ns}.competitive 1",
		f"function {ns}:competitive/topaz/read",
	]
	for score, lang in enumerate(LANGS):
		reader: str = f"@s[scores={{{ns}.lang={score}}}]"
		vote_for, opened, anonymous, factor_text = headers[lang]
		lines += [
			f"execute if score #anonymous {ns}.competitive matches {kind} run tellraw {reader} "
			+ dumps(["\n", badge, vote_for, value("#next_game"), {"text": text, "color": "gray"}, factor_text, factor, " :" if lang == "fr" else ":"])
			for kind, text in enumerate((opened, anonymous))
		]
		for i in range(1, SLOTS + 1):
			voters: str = dumps({"selector": f"@a[tag=!detached,scores={{{ns}.trigger.game_vote=-{i}}}]", "color": "gray"})
			lines += [
				f"execute if data storage {ns}:main selections[{i - 1}] if score #anonymous {ns}.competitive matches {kind} {voted} score @s {ns}.trigger.game_vote matches -{i} "
				f"run tellraw {reader} [{vote_option(i, lang, voted=voted == 'if')}{names}]"
				for kind, names in enumerate((f'," ",{voters}', "")) for voted in ("unless", "if")
			]
	buttons: dict[str, list[object]] = {
		"fr": [
			"Votre groupe a ", value("#topaz"), TOPAZ, ". ", chat_button("Boutique", Trigger.SHOP, "Acheter des points, renforcer un vote ou le retourner contre quelqu'un", "gold"),
			" ", chat_button("Revoir les votes", Trigger.SHOW_VOTES, "Afficher la liste avec les votes du moment", "aqua"),
		],
		"en": [
			"Your group has ", value("#topaz"), TOPAZ, ". ", chat_button("Shop", Trigger.SHOP, "Buy points, strengthen a vote or turn it against someone", "gold"),
			" ", chat_button("See the votes again", Trigger.SHOW_VOTES, "Show the list with the votes so far", "aqua"),
		],
	}
	lines.append(per_lang(f"execute if score @s {ns}.competitive.group matches 1.. run tellraw @s TEXT", **buttons))
	write_function(f"{ns}:competitive/vote/message", "\n".join(lines))
	write_function(f"{ns}:competitive/vote/show", f"""
function {ns}:competitive/shop/is_voting
execute if score #voting {ns}.competitive matches 1 run function {ns}:engine/voting_time/message
""")


def write_tick() -> None:
	""" Write vote/tick, run while the vote is open, and vote/close, which hands the winner to the engine. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/vote"

	def actionbar(condition: str, lang: int, *texts: object) -> str:
		return f"execute if score #vote_slots {ns}.data matches {condition} run title @a[scores={{{ns}.lang={lang}}},tag=!detached] actionbar {dumps(['', *texts])}"

	write_function(f"{path}/tick", f"""
# The winner is known: the reveal goes on until the intro card launches the game
execute if score #voting_timer {ns}.data matches ..-1 run return run function {ns}:competitive/reveal/tick

scoreboard players set #success {ns}.data 0
execute if entity @a[tag=!detached,scores={{{ns}.trigger.game_vote=1..}}] run function {ns}:engine/voting_time/update_votes

# Five seconds are left once everyone has voted
execute store result score #player_count {ns}.data if entity @a[tag=!detached]
execute store result score #vote_count {ns}.data if entity @a[tag=!detached,scores={{{ns}.trigger.game_vote=..-1}}]
execute if score #voting_timer {ns}.data matches 100.. if score #vote_count {ns}.data matches 1.. if score #player_count {ns}.data = #vote_count {ns}.data run function {ns}:engine/voting_time/speed_up

scoreboard players remove #voting_timer {ns}.data 1
scoreboard players operation #remaining {ns}.data = #voting_timer {ns}.data
scoreboard players operation #remaining {ns}.data /= #20 {ns}.data
scoreboard players add #remaining {ns}.data 1
scoreboard players operation #bar {ns}.competitive = #voting_timer {ns}.data
scoreboard players operation #bar {ns}.competitive %= #{BAR_TICKS} {ns}.data
execute if score #success {ns}.data matches 1 run scoreboard players set #bar {ns}.competitive 0
execute if score #bar {ns}.competitive matches 0 if score #vote_slots {ns}.data matches 1.. as {ATTACHED} run function {path}/bar
{actionbar("0", 0, {"text": "Aucun jeu activé n'accepte ce nombre de joueurs", "color": "red"})}
{actionbar("0", 1, {"text": "No game switched on accepts this number of players", "color": "red"})}

execute if score #voting_timer {ns}.data matches 0 if score #vote_slots {ns}.data matches 0 run return run function {path}/start
execute if score #voting_timer {ns}.data matches 0 run function {path}/close
""")
	write_function(f"{path}/close", f"""
scoreboard players set #voting_timer {ns}.data -1
function {ns}:engine/launch_game/main

# The launch reads the vote group of the game, which this vote never went through
data modify storage {ns}:competitive last set from storage {ns}:main current_game
execute if data storage {ns}:main current_variant run function {path}/keep_variant with storage {ns}:main
function {path}/keep_group with storage {ns}:main
function {ns}:engine/group_index with storage {ns}:main
function {ns}:competitive/reveal/start
""")
	write_function(f"{path}/keep_variant", f'$data modify storage {ns}:competitive last set value "$(current_game)_$(current_variant)"')
	write_function(f"{path}/keep_group", f'$data modify storage {ns}:main current_group set from storage {ns}:main minigames[{{id:"$(current_game)"}}].group')


def write_bar() -> None:
	""" Write vote/bar, the time left, the number of votes and the player's own, above their hotbar. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/vote"

	def count(name: str) -> JsonDict:
		return {"score": {"name": name, "objective": f"{ns}.data"}, "color": "yellow"}

	left: dict[str, list[object]] = {
		"fr": ["", {"text": "Fin du vote dans ", "color": "aqua"}, count("#remaining"), " s   ", count("#vote_count"), "/", count("#player_count"), " votes   "],
		"en": ["", {"text": "The vote ends in ", "color": "aqua"}, count("#remaining"), " s   ", count("#vote_count"), "/", count("#player_count"), " votes   "],
	}
	none: dict[str, list[object]] = {
		"fr": [*left["fr"], {"text": "Cliquez sur un jeu dans le chat", "color": "gold"}],
		"en": [*left["en"], {"text": "Click a game in the chat", "color": "gold"}],
	}
	chosen: dict[str, list[object]] = {
		lang: [*left[lang], before, {"nbt": f"selections[$(index)].display_name_{lang}", "storage": f"{ns}:main", "interpret": True}]
		for lang, before in (("fr", "Votre vote : "), ("en", "Your vote: "))
	}
	write_function(f"{path}/bar", f"""
execute unless score @s {ns}.trigger.game_vote matches ..-1 run return run function {path}/bar_none
scoreboard players set #index {ns}.competitive -1
scoreboard players operation #index {ns}.competitive -= @s {ns}.trigger.game_vote
execute store result storage {ns}:competitive temp.index int 1 run scoreboard players get #index {ns}.competitive
function {path}/bar_chosen with storage {ns}:competitive temp
""")
	write_function(f"{path}/bar_none", per_lang("title @s actionbar TEXT", **none))
	write_function(f"{path}/bar_chosen", "\n".join(f"${line}" for line in per_lang("title @s actionbar TEXT", **chosen).splitlines()))


def write_weigh() -> None:
	""" Write vote/weigh, which applies what the groups bought to the votes just counted by the engine.

	The score {ns}.competitive.tally of #<stage>_<slot> keeps the votes after each stage, for the reveal: counted, added, turned negative, doubled, halved.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/vote"
	tally: str = f"{ns}.competitive.tally"

	def weigh(slot: int) -> str:
		offered: str = f"execute if data storage {ns}:main selections[{slot - 1}]"
		voters: str = f"@a[tag=!detached,scores={{{ns}.trigger.game_vote=-{slot}}}]"
		return f"""
scoreboard players operation #0_{slot} {tally} = #vote_game_{slot} {ns}.data
scoreboard players operation #1_{slot} {tally} = #0_{slot} {tally}
scoreboard players operation #1_{slot} {tally} += {voters} {ns}.competitive.extra
scoreboard players operation #2_{slot} {tally} = #1_{slot} {tally}
scoreboard players operation #2_{slot} {tally} -= {voters} {ns}.competitive.cursed
scoreboard players operation #3_{slot} {tally} = #2_{slot} {tally}
execute if score #boost_{slot} {ns}.competitive matches 1 run scoreboard players operation #3_{slot} {tally} *= #2 {ns}.data
scoreboard players operation #4_{slot} {tally} = #3_{slot} {tally}
execute if score #halve_{slot} {ns}.competitive matches 1 run scoreboard players operation #4_{slot} {tally} /= #2 {ns}.data
scoreboard players operation #vote_game_{slot} {ns}.data = #4_{slot} {tally}
{offered} run scoreboard players operation #best {ns}.competitive > #4_{slot} {tally}"""

	slots: range = range(1, SLOTS + 1)
	write_function(f"{path}/weigh", f"""
execute as @a[tag=!detached,scores={{{ns}.competitive.cursed=1..}}] run function {path}/weigh_curse
scoreboard players set #best {ns}.competitive -2147483648
{"".join(weigh(slot) for slot in slots)}

# The engine takes no winner below 0, so when every game is there the best one goes up to 0
{chr(10).join(f"execute if score #best {ns}.competitive matches ..-1 if data storage {ns}:main selections[{slot - 1}] run scoreboard players operation #vote_game_{slot} {ns}.data -= #best {ns}.competitive" for slot in slots)}
""")
	write_function(f"{path}/weigh_curse", f"""
# What turns the vote of @s from its weight to the opposite
scoreboard players set @s {ns}.competitive.cursed 1
scoreboard players operation @s {ns}.competitive.cursed += @s {ns}.competitive.extra
scoreboard players operation @s {ns}.competitive.cursed *= #2 {ns}.data
""")

