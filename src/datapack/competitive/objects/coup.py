""" The coup d'état of a session: it stops the vote, its player fights the boss of the mode _coupdetat, and their game is launched if they win.

The fight gives no points and is not counted as a game. The mode comes back here, to objects/coup/end, once it is over.
"""
# Imports
from stewbeet import Mem, write_function

from ...utils.score import play
from ...utils.timeline import timeline_start, write_timeline
from ..definitions import Trigger
from ..texts import ATTACHED, LANGS, per_lang, trigger_command
from .common import play_guard, proclaim, refuse, use
from .definitions import THING, Thing

# Constants
COUP: Thing = THING["coup"]
FIGHT_TICK: int = 80
""" Between the announcement and the fight. """


# Functions
def write_coup() -> None:
	write_choice()
	write_start()
	write_end()


def write_choice() -> None:
	""" Write objects/coup/list, which adds a button per game that can be played, and objects/coup/choose, what they do. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects/coup"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/list", f"""
$function {path}/check {{key:"$(key)",min_players:$(min_players),max_players:$(max_players)}}
execute store result {store} temp.trigger int 1 run scoreboard players get #rank {ns}.competitive
execute if score #keep {ns}.data matches 1 run function {path}/add_game with {store} temp

scoreboard players add #rank {ns}.competitive 1
data remove {store} temp.entries[0]
execute if data {store} temp.entries[0] run function {path}/list with {store} temp.entries[0]
""")
	write_function(f"{path}/check", f"""
# #keep is 1 for a game switched on that #player_count players can play, even the last one played
scoreboard players set #keep {ns}.data 1
$execute if data {store} config.off.$(key) run scoreboard players set #keep {ns}.data 0
$execute unless score #player_count {ns}.data matches $(min_players)..$(max_players) run scoreboard players set #keep {ns}.data 0
""")
	write_function(f"{path}/add_game", f"""
$data modify {store} temp.button set value {{label:"",width:122,action:{{type:"run_command",command:"{trigger_command("$(trigger)")}"}}}}
{per_lang(f"data modify {store} temp.button.label set from {store} temp.entries[0].display_name_LANG")}
data modify {store} dialog.actions append from {store} temp.button
""")

	write_function(f"{path}/choose", f"""
{play_guard(COUP)}
scoreboard players remove #value {ns}.competitive {Trigger.COUP}
execute store result {store} temp.rank int 1 run scoreboard players get #value {ns}.competitive
data remove {store} temp.entry
function {ns}:competitive/config/read_entry with {store} temp
execute unless data {store} temp.entry run return fail
execute store result score #player_count {ns}.data if entity @a[tag=!detached]
function {path}/check with {store} temp.entry
{refuse(f"if score #keep {ns}.data matches 0", "unplayable")}
function {path}/start
""")


def write_start() -> None:
	""" Write objects/coup/start: the vote is over, everyone is told, then the player is sent to the boss. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects/coup"
	store: str = f"storage {ns}:competitive"
	leader: dict[str, str] = {"selector": "@s", "color": "yellow"}
	game: dict[str, dict[str, object]] = {lang: {"nbt": f"coup.display_name_{lang}", "storage": f"{ns}:competitive", "interpret": True} for lang in LANGS}
	write_function(f"{path}/start", f"""
data modify {store} coup set from {store} temp.entry
scoreboard players set #voting_timer {ns}.data -1
scoreboard players set #reveal {ns}.competitive 0

# The end of the fight gives no points, even after a game that was cancelled
scoreboard players set #captured {ns}.competitive 1
tag @a remove {ns}.coupdetat
tag @s add {ns}.coupdetat
dialog clear {ATTACHED}
title {ATTACHED} actionbar ""

# The mode reads the names of the game in storage main coupdetat
data modify storage {ns}:main coupdetat set value {{}}
data modify {store} temp.aimed set value {{color:"yellow"}}
{chr(10).join(
	f"data modify storage {ns}:main coupdetat.name_{lang} set from {store} coup.display_name_{lang}.text\n"
	f"data modify {store} temp.aimed.{lang} set from {store} coup.display_name_{lang}.text" for lang in LANGS
)}
{use(COUP, aimed=True)}
{proclaim(COUP, ("COUP D'ÉTAT", "COUP D'ÉTAT"), [leader, " lance un coup d'État pour ", game["fr"]], [leader, " starts a coup d'état for ", game["en"]])}
function {ns}:competitive/history/refund
{timeline_start("coup")}
""")
	write_timeline("coup", path, [
		(1, "\n".join((play(ATTACHED, "item.goat_horn.sound.6", 1, 0.8), play(ATTACHED, "entity.lightning_bolt.thunder", 0.5, 0.7)))),
		*((tick, play(ATTACHED, "block.note_block.basedrum", 1, 0.6)) for tick in range(20, FIGHT_TICK, 10)),
		(FIGHT_TICK, f"scoreboard players set #coup_active {ns}.data 0\nfunction {path}/fight"),
	])
	write_function(f"{path}/fight", f"""
execute unless entity @a[tag={ns}.coupdetat,tag=!detached] run return run function {ns}:competitive/intermission
execute as @a[tag={ns}.coupdetat,tag=!detached,limit=1] in {ns}:game run function {ns}:modes/_coupdetat/_force_start
execute in {ns}:game run gamerule minecraft:send_command_feedback false
time of {ns}:game set 6000
""")


def write_end() -> None:
	""" Write objects/coup/end, which the mode calls when the fight is over: the game of the player, or a new vote. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/objects/coup"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/end", f"""
execute unless score #detect_end {ns}.data matches 1 run return run function {ns}:engine/restart

# Back to the state of a vote whose winner is known
function {ns}:engine/disable
gamerule minecraft:send_command_feedback false
scoreboard players set #engine_state {ns}.data 2
scoreboard players set #voting_timer {ns}.data -1
data modify storage {ns}:main current_game set from {store} coup.id
data modify storage {ns}:main current_game_name set from {store} coup.name_fr
data remove storage {ns}:main current_variant
data modify storage {ns}:main current_variant set from {store} coup.variant
data modify {store} last set from {store} coup.key
function {ns}:competitive/vote/keep_group with storage {ns}:main
function {ns}:engine/group_index with storage {ns}:main
function {ns}:engine/launch_game/transition
""")

