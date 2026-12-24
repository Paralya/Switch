""" Competitive session: hours of games between groups, with a menu for the host, a vote on its own map, points and a ranking.

The normal engine still plays the games. Its hooks into this package are the lines reading #state {ns}.competitive.
"""
# Imports
from stewbeet import JsonDict, Mem, write_function

from .auction.main import write_auction
from .banners import write_banners
from .board import write_board
from .camps import write_camps
from .ceremony.main import write_ceremony
from .config import write_config
from .definitions import SETTINGS, Trigger, session_entries
from .details import write_details
from .groups import GROUP_SCORES, write_groups
from .history import write_history
from .limits import write_limits
from .objects.definitions import GOODS, THINGS
from .objects.main import write_objects
from .palace import write_palace
from .points import write_points
from .profiles import write_profiles
from .requests import write_requests
from .reveal.main import write_reveal
from .session import write_session
from .shop.main import write_shop
from .signs import write_signs
from .squads.main import write_squads
from .stalls.main import write_stalls
from .stalls.targets import places
from .texts import dumps, write_dialog_show
from .topaz import write_topaz
from .vote import write_vote

# Constants
OBJECTIVES: tuple[str, ...] = (
	*GROUP_SCORES, "group", "ask", "ask_ticks", "clicked", "game", "camp", "present", "small", "shared", "turns", "kills", "out", "key", "rank", "earned", "outcome", "place",
	"extra", "cursed", "purchased", "tally", "orb_age", "orb_slot", "orb_lane", "orb_tip", "orb_votes", "hold", "note", "looked_at", "at_stall", *(f"seen_{good.key}" for good in GOODS),
	"roll", "idle", "view", *(f"boat_{name}_{axis}" for name in ("place", "speed", "given") for axis in ("x", "z")),
)
""" Scores {ns}.competitive.<name>, on top of the globals of {ns}.competitive. """


# Functions
def main() -> None:
	entries: list[JsonDict] = session_entries()
	write_load(entries)
	write_trigger(len(entries))
	write_dialog_show()
	write_signs()
	write_config(entries)
	write_limits()
	write_profiles()
	write_groups()
	write_banners()
	write_requests()
	write_palace()
	write_session()
	write_vote()
	write_reveal()
	write_map_choice()
	write_camps()
	write_squads()
	write_points()
	write_topaz()
	write_shop()
	write_stalls()
	write_objects()
	write_history()
	write_auction()
	write_board()
	write_details()
	write_ceremony()


def write_load(entries: list[JsonDict]) -> None:
	""" Write competitive/load, which leaves a session in progress as it is. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	objectives: str = "\n".join(f"scoreboard objectives add {ns}.competitive.{name} dummy" for name in OBJECTIVES)
	write_function(f"{path}/load", f"""
scoreboard objectives add {ns}.competitive dummy
{objectives}
scoreboard objectives add {ns}.trigger.competitive trigger
scoreboard players add #state {ns}.competitive 0
data modify storage {ns}:competitive entries set value {dumps(entries)}
data modify storage {ns}:competitive places set value {dumps(places())}
function {path}/banners/load
execute if score #state {ns}.competitive matches 2.. run function {path}/group/name_after_players
execute unless data storage {ns}:competitive config run function {path}/config/default
""")


def write_trigger(entry_count: int) -> None:
	""" Write competitive/menu, which only an operator can run, and competitive/trigger, which answers every button: the game asks to confirm the ones that run a function. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	value: str = f"score #value {ns}.competitive matches"
	write_function(f"{path}/menu", f"""
tag @s add {ns}.competitive.host
function {path}/dialog/home/main
""")

	player_actions: dict[str, str] = {
		f"{Trigger.ACCEPT}..{Trigger.ACCEPT + 99999}": "request/accept", f"{Trigger.REFUSE}..{Trigger.REFUSE + 99999}": "request/refuse",
		f"{Trigger.BARE}": "shop/open", f"{Trigger.SHOP}": "shop/open", f"{Trigger.BUY_POINT}": "shop/buy_point",
		**{f"{Trigger.BUY + rank}": f"shop/buy_{good.key}" for rank, good in enumerate(GOODS)},
		f"{Trigger.CHOOSE_RECEIVER}": "shop/choose_receiver", f"{Trigger.SHOW_VOTES}": "vote/show", f"{Trigger.HISTORY}": "history/show",
		f"{Trigger.GIVE_TO}..{Trigger.GIVE_TO + 99999}": "shop/choose_amount", f"{Trigger.GIVE}..{Trigger.GIVE + 99999}": "shop/give",
		f"{Trigger.OBJECTS}": "objects/main", f"{Trigger.PLAY}..{Trigger.PLAY + len(THINGS) - 1}": "objects/play",
		f"{Trigger.CURSE}..{Trigger.CURSE + 99999}": "objects/use_curse", f"{Trigger.BOOST + 1}..{Trigger.BOOST + 9}": "objects/use_boost",
		f"{Trigger.HALVE + 1}..{Trigger.HALVE + 9}": "objects/use_halve", f"{Trigger.PROTECT + 1}..{Trigger.PROTECT + 9}": "objects/use_immunity",
		f"{Trigger.ROB}..{Trigger.ROB + 49}": "objects/use_theft", f"{Trigger.HEX}..{Trigger.HEX + 49}": "objects/use_hex",
		f"{Trigger.COUP}..{Trigger.COUP + 199}": "objects/coup/choose",
	}
	host_actions: dict[str, str] = {
		f"{Trigger.HOME}": "dialog/home/main", f"{Trigger.SETTINGS}": "dialog/settings/main", f"{Trigger.GAMES}": "dialog/games/main",
		f"{Trigger.MAPS}": "dialog/maps/main", f"{Trigger.PROFILES}": "dialog/profiles/main", f"{Trigger.PLAYERS}": "dialog/players/main",
		f"{Trigger.OPEN}": "open", f"{Trigger.LAUNCH}": "launch", f"{Trigger.FORCE_LAUNCH}": "force_launch", f"{Trigger.LAST_GAME}": "ask_last_game",
		f"{Trigger.ASK_CLOSE}": "dialog/close/main", f"{Trigger.CLOSE}": "close",
		**{f"{Trigger.LOWER_SETTING + rank}": f"config/lower_{setting.key}" for rank, setting in enumerate(SETTINGS)},
		**{f"{Trigger.RAISE_SETTING + rank}": f"config/raise_{setting.key}" for rank, setting in enumerate(SETTINGS)},
		f"{Trigger.TOGGLE_GAME}..{Trigger.TOGGLE_GAME + entry_count - 1}": "config/toggle_game",
		f"{Trigger.GAME_MAPS}..{Trigger.GAME_MAPS + entry_count - 1}": "config/game_maps",
		f"{Trigger.LOAD_PROFILE}..{Trigger.LOAD_PROFILE + 99}": "config/load_profile",
		f"{Trigger.DELETE_PROFILE}..{Trigger.DELETE_PROFILE + 99}": "config/ask_delete",
		f"{Trigger.OVERWRITE_PROFILE}..{Trigger.OVERWRITE_PROFILE + 99}": "config/overwrite_profile",
		f"{Trigger.CONFIRM_DELETE}..{Trigger.CONFIRM_DELETE + 99}": "config/delete_profile",
		f"{Trigger.TOGGLE_MAP}..{Trigger.TOGGLE_MAP + 1000 * entry_count - 1}": "config/toggle_map",
		f"{Trigger.REMOVE}..{Trigger.REMOVE + 99999}": "group/remove_by_host", f"{Trigger.ADD}..{Trigger.ADD + 99999}": "group/add_by_host",
	}

	def dispatch(actions: dict[str, str]) -> str:
		return "\n".join(f"execute if {value} {numbers} run return run function {path}/{action}" for numbers, action in actions.items())

	write_function(f"{path}/trigger", f"""
scoreboard players operation #value {ns}.competitive = @s {ns}.trigger.competitive
scoreboard players set @s {ns}.trigger.competitive 0
execute if {value} {Trigger.CLOSE_DIALOG} run return run dialog clear @s
{dispatch(player_actions)}

execute unless entity @s[tag={ns}.competitive.host] run return fail
{dispatch(host_actions)}
""")


def write_map_choice() -> None:
	""" Write map/choose, which maps/choose_map_for hands over to during a session: a map the host kept, unseen in this session if one is left. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/map"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/choose", f"""
data modify {store} temp.allowed set value []
data modify {store} temp.unseen set value []
$data modify {store} temp.maps set value $(maps)
$data modify {store} temp.candidate set value {{pool:"$(id)"}}
function {path}/next

data modify storage {ns}:temp maps_to_choose set from {store} temp.unseen
execute unless data {store} temp.unseen[0] run data modify storage {ns}:temp maps_to_choose set from {store} temp.allowed
$execute unless data {store} temp.allowed[0] run data modify storage {ns}:temp maps_to_choose set value $(maps)
function {ns}:maps/load

data modify {store} temp.candidate.map set from storage {ns}:main map
function {path}/remember with {store} temp.candidate
""")
	write_function(f"{path}/next", f"""
data modify {store} temp.candidate.map set from {store} temp.maps[0]
function {path}/keep with {store} temp.candidate
data remove {store} temp.maps[0]
execute if data {store} temp.maps[0] run function {path}/next
""")
	write_function(f"{path}/keep", f"""
$execute if data {store} config.banned.$(pool).$(map) run return 0
data modify {store} temp.allowed append from {store} temp.candidate.map
$execute unless data {store} seen.$(pool).$(map) run data modify {store} temp.unseen append from {store} temp.candidate.map
""")
	write_function(f"{path}/remember", f"$data modify {store} seen.$(pool).$(map) set value 1b")

