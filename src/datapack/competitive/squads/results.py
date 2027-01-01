""" The result of a game played in groups: how many are left, which one wins, and one place for all the members of a group. """
# Imports
from stewbeet import JsonDict, Mem, write_function

from ...modes.definitions import ALIVE
from ..texts import ATTACHED, LANGS, dumps, tell
from .definitions import WAITING


# Functions
def write_results() -> None:
	write_survivors()
	write_ranking()
	write_winners()


def write_survivors() -> None:
	""" Write squads/count_alive, which sets #remaining_players to the number of groups with a player alive. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads"
	waiting: str = f"{ns}.{WAITING}"
	write_function(f"{path}/count_alive", f"""
scoreboard players set #remaining_players {ns}.data 0
tag @a[tag=!detached,{ALIVE}] add {waiting}
execute as @a[tag={waiting}] run function {path}/count_group
""")
	write_function(f"{path}/count_group", f"""
execute unless entity @s[tag={waiting}] run return 0
scoreboard players add #remaining_players {ns}.data 1
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
tag @a[tag={waiting},predicate={ns}:competitive/same_group] remove {waiting}
""")


def write_ranking() -> None:
	""" Write squads/keep_captains, which leaves one player per group in the ranking, with the best key of its members, and squads/share_places. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads"
	unranked: str = f"{ns}.competitive.unranked"
	captain: str = f"{ns}.competitive.captain"
	key: str = f"{ns}.competitive.key"
	ours: str = f"@a[tag={ns}.competitive.player,predicate={ns}:competitive/same_group]"
	write_function(f"{path}/keep_captains", f"""
scoreboard players set @a[tag={unranked},tag={ns}.watcher] {key} -2000000000
execute as @a[tag={unranked}] run function {path}/lead_group
execute store result score #players {ns}.competitive if entity @a[tag={unranked}]
""")
	write_function(f"{path}/lead_group", f"""
execute unless entity @s[tag={unranked}] run return 0
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
scoreboard players operation @s {key} > {ours} {key}
tag {ours} remove {unranked}
tag @s add {unranked}
tag @s add {captain}
""")
	write_function(f"{path}/share_places", f"""
execute as @a[tag={captain}] run function {path}/share_place
tag @a remove {captain}
""")
	write_function(f"{path}/share_place", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
{chr(10).join(f"scoreboard players operation {ours} {ns}.competitive.{score} = @s {ns}.competitive.{score}" for score in ("rank", "earned"))}
""")


def write_winners() -> None:
	""" Write squads/winners, run once the mode named its winners: their teammates win too, and everyone reads which group it is. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/squads/winners"
	store: str = f"storage {ns}:competitive"
	waiting: str = f"{ns}.{WAITING}"
	winner: str = f"tag={ns}.end_winner"
	ours: str = f"predicate={ns}:competitive/same_group"

	def groups(lang: str) -> JsonDict:
		return {"nbt": f"temp.winners_{lang}[]", "storage": f"{ns}:competitive", "interpret": True, "separator": ", "}

	names: JsonDict = {"selector": f"@a[tag=!detached,{winner}]", "color": "yellow"}
	messages: dict[str, str] = {
		"0": tell(ATTACHED, ["Temps écoulé, aucun groupe ne gagne"], ["Time is up, no group wins"]),
		"1": tell(ATTACHED, ["Le groupe ", groups("fr"), " gagne la partie : ", names], ["The ", groups("en"), " group wins the game: ", names]),
		"2..": tell(ATTACHED, ["Égalité entre les groupes ", groups("fr")], ["Tie between the groups ", groups("en")]),
	}
	titles: list[str] = [f"title {ATTACHED} times 10 60 20"]
	for score, (lang, text) in enumerate(zip(LANGS, ("gagne la partie", "wins the game"), strict=True)):
		readers: str = f"@a[tag=!detached,scores={{{ns}.lang={score}}}]"
		titles += [f"title {readers} subtitle {dumps({'text': text})}", f"title {readers} title {dumps(groups(lang))}"]

	write_function(f"{path}/main", f"""
execute as @a[tag=!detached,{winner}] run function {path}/bring_mates

{chr(10).join(f"data modify {store} temp.winners_{lang} set value []" for lang in LANGS)}
tag @a[tag=!detached,{winner}] add {waiting}
execute as @a[tag={waiting}] run function {path}/name_group
execute store result score #winning {ns}.competitive if data {store} temp.winners_fr[]

{chr(10).join(f"execute if score #winning {ns}.competitive matches {count} run {line}" for count, lines in messages.items() for line in lines.splitlines())}
{chr(10).join(f"execute if score #winning {ns}.competitive matches 1 run {line}" for line in titles)}
""")
	write_function(f"{path}/bring_mates", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute as @a[tag=!detached,tag=!{ns}.end_winner,{ours}] at @s run function {ns}:engine/add_win
""")
	write_function(f"{path}/name_group", f"""
execute unless entity @s[tag={waiting}] run return 0
execute store result {store} temp.group int 1 run scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
tag @a[tag={waiting},{ours}] remove {waiting}
function {path}/append with {store} temp
""")
	write_function(f"{path}/append", "\n".join(
		f"$data modify {store} temp.winners_{lang} append from {store} groups.$(group).label_{lang}" for lang in LANGS
	))

