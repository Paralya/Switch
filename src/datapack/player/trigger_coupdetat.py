# Imports
from itertools import chain

from stewbeet import JsonDict, Mem, TextComponent, write_function

from ..competitive.definitions import NO_LIMIT
from ..competitive.limits import entry_limits
from ..competitive.texts import LANGS, LIGHT_RED, QUIET, dialog, per_lang
from ..maps.generation.global_files import map_pools
from ..modes.catalogue import MODES
from ..modes.spec import ModeSpec
from ..shop.shared_memory import icon


def write_trigger_coupdetat() -> None:
	""" Write the coup d'etat trigger, which lets players vote to force a game. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:player"

	# /trigger/coupdetat/action
	write_function(f"{path}/trigger/coupdetat/action", f"""
# Error if a game is not running, someone is already in a coup d'état, a competitive session is open or the player cannot pay
execute if score #state {ns}.competitive matches 1.. run return run function {ns}:player/trigger/coupdetat/error
execute unless score #engine_state {ns}.data matches 3 run return run function {ns}:player/trigger/coupdetat/error
execute if score #coupdetat {ns}.data matches 1 run return run function {ns}:player/trigger/coupdetat/error
execute if data storage {ns}:main {{current_game:"_coupdetat"}} run return run function {ns}:player/trigger/coupdetat/error
execute unless score @s {ns}.money matches 100.. run playsound entity.villager.no ambient @s
execute unless score @s {ns}.money matches 100.. run return run function {ns}:player/translations/trigger_coupdetat_too_poor

# Start the vote for coup d'état
data modify storage {ns}:temp input set value {{index_hundred:0}}
execute store result storage {ns}:temp input.index_hundred int 1 run scoreboard players get @s {ns}.trigger.coupdetat
function {ns}:player/trigger/coupdetat/launch_vote with storage {ns}:temp input
""")

	# /trigger/coupdetat/display
	write_function(f"{path}/trigger/coupdetat/display", per_lang("dialog show @s TEXT", **{lang: games_dialog(lang) for lang in LANGS}))

	# /trigger/coupdetat/error
	write_function(f"{path}/trigger/coupdetat/error", f"""
# Playsound and tellraw
playsound entity.villager.no ambient @s
function {ns}:player/translations/trigger_coupdetat_error
""")

	# /trigger/coupdetat/launch_vote
	write_function(f"{path}/trigger/coupdetat/launch_vote", f"""
# Extract the wanted minigame by using the index_hundred
$data modify storage {ns}:main coupdetat set from storage {ns}:main minigames[{{index_hundred:$(index_hundred)}}]

# Set up score vote
scoreboard objectives remove {ns}.trigger.coupdetat_vote
scoreboard objectives add {ns}.trigger.coupdetat_vote trigger
scoreboard players enable @a[tag=!detached] {ns}.trigger.coupdetat_vote
scoreboard players set #coupdetat {ns}.data 1

# Remove 100 sapphires from the player
function {ns}:engine/spend_money {{amount:100}}
function {ns}:stats/util_update_player

# Tag player to indicate they are in a coup d'état
tag @a remove {ns}.coupdetat
tag @s add {ns}.coupdetat

# Ask players to support the coup d'état
function {ns}:player/translations/trigger_coupdetat_launch_vote
""")

	# /trigger/coupdetat/main
	write_function(f"{path}/trigger/coupdetat/main", f"""
# Display & Actions
execute if score @s {ns}.trigger.coupdetat matches 1 run function {ns}:player/trigger/coupdetat/display
execute if score @s {ns}.trigger.coupdetat matches 100.. run function {ns}:player/trigger/coupdetat/action
playsound ui.button.click ambient @s

# Reset
scoreboard players set @s {ns}.trigger.coupdetat 0
""")

	# /trigger/coupdetat/player_vote
	write_function(f"{path}/trigger/coupdetat/player_vote", f"""
# A counted vote is at -1, where trigger/enable leaves it locked: a second click announces nothing
scoreboard players set @s {ns}.trigger.coupdetat_vote -1

# Votes out of the half of the players, rounded up
execute store result score #votes {ns}.data if entity @a[scores={{{ns}.trigger.coupdetat_vote=-1}},tag=!detached]
execute store result score #votes_max {ns}.data if entity @a[tag=!detached]
scoreboard players add #votes_max {ns}.data 1
scoreboard players operation #votes_max {ns}.data /= #2 {ns}.data

function {ns}:player/translations/trigger_coupdetat_player_vote
function {ns}:sounds/vote/cast
""")


def games_dialog(lang: str) -> JsonDict:
	""" The rules of the coup d'état over a button per game, laid out as the games of a competitive session. A click closes it. """
	sapphire: JsonDict = icon("sapphire")
	texts: dict[str, list[TextComponent]] = {
		"fr": [
			{"text": "Un vote décide si vous affrontez un boss après la partie en cours.\n", "color": QUIET},
			{"text": "Victoire : votre mini-jeu est lancé et vous récupérez 50", "color": "green"}, sapphire, "\n",
			{"text": "Défaite, ou moins de 50% des votes : vous perdez les 100", "color": LIGHT_RED}, sapphire,
		],
		"en": [
			{"text": "A vote decides whether you fight a boss after the current game.\n", "color": QUIET},
			{"text": "Victory: your minigame is launched and you get 50", "color": "green"}, sapphire, {"text": " back\n", "color": "green"},
			{"text": "Defeat, or less than 50% of the votes: you lose the 100", "color": LIGHT_RED}, sapphire,
		],
	}
	spend, launch = {"fr": ("Dépensez 100", " pour lancer un coup d'état vers "), "en": ("Spend 100", " to start a coup d'état for ")}[lang]
	pools: dict[str, dict[str, list[str]]] = map_pools()

	def limits(mode: ModeSpec) -> str:
		maps: list[str] = list(chain.from_iterable(pools[mode.id].values()))
		return entry_limits({"min_players": mode.min_players, "max_players": mode.max_players or NO_LIMIT, "maps": maps}, lang)

	buttons: list[JsonDict] = [
		{
			"label": mode.display_name(lang), "width": 122,
			"tooltip": [f"{limits(mode)}\n", spend, sapphire, launch, {"text": mode.display_name(lang), "color": "yellow"}],
			"action": {"type": "run_command", "command": f"/trigger {Mem.ctx.project_id}.trigger.coupdetat set {index * 100}"},
		}
		for index, mode in enumerate(MODES, start=1)
	]
	title: str = {"fr": "Coup d'état (prix : 100", "en": "Coup d'état (price: 100"}[lang]
	return dialog(
		{"text": title, "extra": [sapphire, ")"]}, [["", *texts[lang]]], buttons, columns=4, back={"label": {"translate": "gui.cancel"}},
	) | {"after_action": "close"}

