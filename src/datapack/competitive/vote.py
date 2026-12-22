""" The vote of a session: some games drawn among the ones allowed, plus a random one, on the map between two games.

It fills the "selections" of the engine and is its round 3, so the count of the votes, the tie break and the launch are the engine's.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from ..engine.translations import vote_option
from .texts import LANGS, dumps, value

# Constants
VOTE_ROUND: int = 3
""" Value of #vote_round {ns}.data during this vote. """
SLOTS: int = 8

RANDOM_LORE: dict[str, tuple[str, str]] = {
	"fr": ("Aléatoire", "Un jeu tiré au hasard parmi ceux\nqui ne sont pas proposés"),
	"en": ("Random", "A game drawn at random among\nthe ones not offered"),
}


# Functions
def write_vote() -> None:
	write_draw()
	write_message()
	write_tick()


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
{vote_reset}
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
	""" Write vote/message, the list of the games as a player sees it, with the names of the voters when the vote is open. """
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
	write_function(f"{ns}:competitive/vote/message", "\n".join(lines))


def write_tick() -> None:
	""" Write vote/tick, run while the vote is open, and vote/close, which hands the winner to the engine. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/vote"

	def actionbar(condition: str, lang: int, *texts: object) -> str:
		return f"execute if score #vote_slots {ns}.data matches {condition} run title @a[scores={{{ns}.lang={lang}}},tag=!detached] actionbar {dumps(['', *texts])}"

	remaining: JsonDict = {"score": {"name": "#remaining", "objective": f"{ns}.data"}, "color": "yellow"}
	write_function(f"{path}/tick", f"""
# The winner is known and its intro card is running
execute if score #voting_timer {ns}.data matches ..-1 run return 0

scoreboard players set #success {ns}.data 0
execute if entity @a[tag=!detached,scores={{{ns}.trigger.game_vote=1..}}] run function {ns}:engine/voting_time/update_votes
execute if score #success {ns}.data matches 1 run schedule function {ns}:engine/voting_time/schedule_message 1s replace

# Five seconds are left once everyone has voted
execute store result score #player_count {ns}.data if entity @a[tag=!detached]
execute store result score #vote_count {ns}.data if entity @a[tag=!detached,scores={{{ns}.trigger.game_vote=..-1}}]
execute if score #voting_timer {ns}.data matches 100.. if score #vote_count {ns}.data matches 1.. if score #player_count {ns}.data = #vote_count {ns}.data run function {ns}:engine/voting_time/speed_up

scoreboard players remove #voting_timer {ns}.data 1
scoreboard players operation #remaining {ns}.data = #voting_timer {ns}.data
scoreboard players operation #remaining {ns}.data /= #20 {ns}.data
scoreboard players add #remaining {ns}.data 1
{actionbar("1..", 0, {"text": "Fin du vote dans ", "color": "aqua"}, remaining, " s")}
{actionbar("1..", 1, {"text": "The vote ends in ", "color": "aqua"}, remaining, " s")}
{actionbar("0", 0, {"text": "Aucun jeu activé n'accepte ce nombre de joueurs", "color": "red"})}
{actionbar("0", 1, {"text": "No game switched on accepts this number of players", "color": "red"})}

execute if score #voting_timer {ns}.data matches 0 if score #vote_slots {ns}.data matches 0 run return run function {path}/start
execute if score #voting_timer {ns}.data matches 0 run function {path}/close
""")
	write_function(f"{path}/close", f"""
scoreboard players set #voting_timer {ns}.data -1
schedule clear {ns}:engine/voting_time/schedule_message
function {ns}:engine/launch_game/main

# The launch reads the vote group of the game, which this vote never went through
data modify storage {ns}:competitive last set from storage {ns}:main current_game
execute if data storage {ns}:main current_variant run function {path}/keep_variant with storage {ns}:main
function {path}/keep_group with storage {ns}:main
function {ns}:engine/group_index with storage {ns}:main
""")
	write_function(f"{path}/keep_variant", f'$data modify storage {ns}:competitive last set value "$(current_game)_$(current_variant)"')
	write_function(f"{path}/keep_group", f'$data modify storage {ns}:main current_group set from storage {ns}:main minigames[{{id:"$(current_game)"}}].group')

