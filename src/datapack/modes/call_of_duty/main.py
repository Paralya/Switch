""" Call of Duty: a Multiplayer match of MC Guns System, played by the attached players on one of its maps.

MC Guns System runs the match, with its classes, respawns and scores. This mode hosts it through the tags `#mgs:multiplayer/host/*`:
it picks the map and the gamemode, shows the map, follows who comes and goes, and rewards the winners.
"""
# Imports
import json

from stewbeet import Mem, write_function

from ..emit import write_modes_calls
from .maps import VIEWS, write_maps
from .translations import write_translations

# Constants
FORFEIT_SECONDS: int = 30
""" How long the last side waits for an opponent before it wins. """


# Functions
def write_mode() -> None:
	ns: str = Mem.ctx.project_id
	mode: str = "call_of_duty"
	path: str = f"{ns}:modes/{mode}"
	in_match: str = "scores={mgs.mp.in_game=1}"

	write_modes_calls(mode)
	write_maps()
	write_translations(FORFEIT_SECONDS)

	# /start (a refused match ends the game at once, such as without the version of MC Guns System that has these tags)
	write_function(f"{path}/start", f"""
scoreboard players set #detect_end {ns}.data 0
scoreboard players set #cod_opposed {ns}.data 0
scoreboard players set #cod_alone {ns}.data 0
scoreboard players set #cod_forfeit {ns}.data 0
tag @a remove {ns}.winner
function {ns}:maps/choose_map_for {{id:"{mode}", maps:{json.dumps(list(VIEWS))}}}

data modify storage {ns}:temp match set value {{gamemode:"ffa",players:"@a[tag=!detached]"}}
data modify storage {ns}:temp match.gamemode set from storage {ns}:main current_variant
data modify storage {ns}:temp match.map_id set from storage {ns}:main map
execute store success score #cod_playing {ns}.data run function #mgs:multiplayer/host/start with storage {ns}:temp match
execute if score #cod_playing {ns}.data matches 0 run function {path}/translations/refused
execute if score #cod_playing {ns}.data matches 0 run scoreboard players set #detect_end {ns}.data 1
""")

	# /placed (the intro flies each player to the spawn they now stand on)
	write_function(f"{path}/placed", f"""
execute unless score #cod_playing {ns}.data matches 1 run return fail
data remove storage {ns}:maps intro_spots
execute as @a[tag=!detached] run function {ns}:maps/intro_spot/remember
function {path}/intro with storage {ns}:main
""", tags=["mgs:multiplayer/on_players_placed"])
	write_function(f"{path}/intro", f"$function {path}/maps/$(map)/intro")

	# /tick
	write_function(f"{path}/tick", f"""
execute if score #detect_end {ns}.data matches 1 run return run function {path}/process_end
execute as @a[tag=detached,{in_match}] run function #mgs:multiplayer/host/leave
execute unless entity @a[tag=!detached,tag={ns}.in_map_intro] run function #mgs:multiplayer/host/begin
""")

	# /second (the clock of the gamemodes played in rounds starts again each time, so it has no sound for its last seconds)
	write_function(f"{path}/second", f"""
execute store result score #remaining_time {ns}.data run scoreboard players get #mp_timer mgs.data
scoreboard players operation #remaining_time {ns}.data /= #20 {ns}.data
execute if data storage mgs:multiplayer game{{gamemode:"snd"}} run scoreboard players operation #last_time {ns}.data = #remaining_time {ns}.data
execute if data storage mgs:multiplayer game{{gamemode:"demo"}} run scoreboard players operation #last_time {ns}.data = #remaining_time {ns}.data

execute if score #cod_playing {ns}.data matches 1 run function {path}/opponents
""")

	# /opponents
	write_function(f"{path}/opponents", f"""
execute store result score #cod_sides {ns}.data if entity @a[{in_match}]
execute unless data storage mgs:multiplayer game{{gamemode:"ffa"}} store success score #cod_sides {ns}.data if entity @a[scores={{mgs.mp.in_game=1,mgs.mp.team=1}}]
execute unless data storage mgs:multiplayer game{{gamemode:"ffa"}} if entity @a[scores={{mgs.mp.in_game=1,mgs.mp.team=2}}] run scoreboard players add #cod_sides {ns}.data 1

execute if score #cod_sides {ns}.data matches 2.. run scoreboard players set #cod_alone {ns}.data 0
execute if score #cod_sides {ns}.data matches 2.. run return run scoreboard players set #cod_opposed {ns}.data 1

# A game forced with a single side lasts as long as a real one
execute unless score #cod_opposed {ns}.data matches 1 run return 0
scoreboard players add #cod_alone {ns}.data 1
execute if score #cod_alone {ns}.data matches 1 run function {path}/translations/alone
execute if score #cod_alone {ns}.data matches ..{FORFEIT_SECONDS} run return 0
scoreboard players set #cod_forfeit {ns}.data 1
function #mgs:multiplayer/host/stop
""")

	# /match_end (the teams still hold, so the names show their colours)
	write_function(f"{path}/match_end", f"""
execute unless score #cod_playing {ns}.data matches 1 run return fail
scoreboard players set #cod_playing {ns}.data 0
scoreboard players set #detect_end {ns}.data 1

tag @a[tag=!detached,tag=mgs.xp_winner] add {ns}.winner
execute if score #cod_forfeit {ns}.data matches 1 run tag @a[tag=!detached,{in_match}] add {ns}.winner
function {path}/translations/match_end

# The class menu, which a player can leave open
dialog clear @a[tag=!detached]
""", tags=["mgs:multiplayer/on_game_end"])

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data matches 1 run scoreboard objectives setdisplay list {ns}.stats.wins
execute if score #process_end {ns}.data matches 1 as @a[tag=!detached,tag={ns}.winner] at @s run function {ns}:engine/add_win
execute if score #process_end {ns}.data matches 1 run tag @a remove {ns}.winner
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:utils/to_spectator
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /stop (MC Guns System gives its players and the server back as it found them, after the engine has set both for the next vote)
	write_function(f"{path}/stop", f"""
scoreboard players set #cod_playing {ns}.data 0
function #mgs:multiplayer/host/stop
dialog clear @a[tag=!detached]
function {ns}:utils/reset_gamerules
scoreboard objectives setdisplay list {ns}.stats.wins
execute as @a[tag=!detached] run gamemode spectator @s
""")

	# /joined (a player who only disconnected keeps their place in the match)
	write_function(f"{path}/joined", f"""
function {ns}:translations/common/joined_reconnect
execute if score #cod_playing {ns}.data matches 1 run function #mgs:multiplayer/host/join
execute if score #cod_playing {ns}.data matches 1 if score @s mgs.mp.in_game matches 1 run return 1

function {ns}:utils/to_spectator
function {path}/watch with storage {ns}:main
""")
	write_function(f"{path}/watch", f"$function {path}/maps/$(map)/watch")

	# /kill (as the killer: the game itself counts the kills of a knife, never those of a gun)
	write_function(f"{path}/kill", f"""
execute unless score #cod_playing {ns}.data matches 1 run return fail
execute unless entity @a[tag=mgs.temp_victim] run return fail
execute if score #mp_kill_vanilla mgs.data matches 1 run return fail
scoreboard players add @s {ns}.kill 1
scoreboard players add @s {ns}.stats.kills 1
""", tags=["mgs:signals/on_kill"])

