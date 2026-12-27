# Imports
from stewbeet import Mem, write_function

from ..maps.generation.survival import MAP_TITLE_TICKS, TRAVEL_TICKS
from .landing import write_landing


def write_signals() -> None:
	""" Write the signal functions that dispatch each engine event to the current mode. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:engine"
	write_landing()

	# /signals/inventory_changed runs on every slot change: no macro, which fails to build for each mode without a listener
	listeners: str = "".join(
		f'execute if data storage {ns}:main {{current_game:"{name.split("/")[1]}"}} in {ns}:game run function {name}\n'
		for name in sorted(Mem.ctx.data.functions) if name.startswith(f"{ns}:modes/") and name.endswith("/calls/inventory_changed"))
	write_function(f"{path}/signals/inventory_changed", f"""
# Revoke inventory_changed advancement
advancement revoke @s only {ns}:inventory_changed

# Learn the kit layout a second after the first change
tag @s[tag={ns}.layout.active,tag=!detached] add {ns}.layout.dirty
execute if entity @s[tag={ns}.layout.dirty] unless score @s {ns}.layout.cd matches 1.. run scoreboard players set @s {ns}.layout.cd 20

# A click on a banner of the forming competitive session
execute if score #state {ns}.competitive matches 1 unless score #drawing {ns}.competitive matches 1 run tag @s[tag=!detached] add {ns}.competitive.moved

# Put back a lobby overlay piece taken by the mouse
execute if entity @s[tag=detached,tag=!{ns}.lobby_setup] run function {ns}:player/restore_lobby_gui

# Launch inventory_changed signal to the modes listening to it
{listeners}""")

	# /signals/joined
	write_function(f"{path}/signals/joined", f"""
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/turns/rejoin

# Launch joined signal
data modify storage {ns}:main input set value {{id:""}}
data modify storage {ns}:main input.id set from storage {ns}:main current_game
function {ns}:engine/signals/macro_joined with storage {ns}:main input
""")

	# /signals/macro_joined
	write_function(f"{path}/signals/macro_joined", f"""
$execute in {ns}:game run function {ns}:modes/$(id)/calls/joined
""")

	# /signals/macro_second
	write_function(f"{path}/signals/macro_second", f"""
$execute in {ns}:game run function {ns}:modes/$(id)/calls/second
""")

	# /signals/macro_start
	write_function(f"{path}/signals/macro_start", f"""
$execute in {ns}:game run function {ns}:modes/$(id)/calls/start
""")

	# /signals/macro_stop
	write_function(f"{path}/signals/macro_stop", f"""
$execute in {ns}:game run function {ns}:modes/$(id)/calls/stop
""")

	# /signals/macro_tick
	write_function(f"{path}/signals/macro_tick", f"""
$execute in {ns}:game run function {ns}:modes/$(id)/calls/tick
""")

	# /signals/second
	write_function(f"{path}/signals/second", f"""
# Hold the countdown while the intro cinematic still holds the players: the wall clock that drives
# this signal keeps counting under lag while the cinematic (map title, then travel) only advances
# per tick, so without this gate a mode's negative "seconds" countdown could arm its end-detection
# while every player is still riding the cinematic in spectator (game ends on start). Gating on the
# live cameras of the games' dimension (capped to the intro window in GAME ticks) releases the very
# second players land, and never delays the maps that have no intro cinematic (kart_racer_relai, build_battle)
execute if score #game_ticks {ns}.data matches ..{MAP_TITLE_TICKS + TRAVEL_TICKS + 19} if score #entities cinemalya.data matches 1.. in {ns}:game if entity @e[type=item_display,tag=cinemalya.cinematic,distance=0..] run return 1
execute if score #landing {ns}.data matches 1.. if score #game_ticks {ns}.data matches 5.. run function {ns}:engine/landing/second

# Once the game is over the mode's second no longer runs, see process_end/stage
execute if score #end_staged {ns}.data matches 1 run return 1

# Launch second signal
data modify storage {ns}:main input set value {{id:""}}
data modify storage {ns}:main input.id set from storage {ns}:main current_game
function {ns}:engine/signals/macro_second with storage {ns}:main input

# The last ten seconds, in the modes whose clock runs
execute if score #remaining_time {ns}.data matches 1..10 unless score #remaining_time {ns}.data = #last_time {ns}.data run function {ns}:sounds/time_up/second
scoreboard players operation #last_time {ns}.data = #remaining_time {ns}.data
""")

	# /signals/start
	write_function(f"{path}/signals/start", f"""
execute if score #state {ns}.competitive matches 2 unless data storage {ns}:main {{current_game:"_coupdetat"}} run function {ns}:competitive/points/begin

# Reset the game tick counter (drives the intro grace of the per-second signal, see signals/second)
scoreboard players set #game_ticks {ns}.data 0
scoreboard players set #remaining_players {ns}.data 0

# Log message
function {ns}:engine/log_message/game_started with storage {ns}:main

# Clear voting message
schedule clear {ns}:engine/voting_time/schedule_message

# Repair dependencies libraries
function #{ns}:dependencies

# Launch start signal
data modify storage {ns}:main input set value {{id:""}}
data modify storage {ns}:main input.id set from storage {ns}:main current_game
function {ns}:engine/signals/macro_start with storage {ns}:main input
function {ns}:engine/landing/start

# Start map intro explicitly in the game dimension: start_state can be reached from a server context (force start, coup d'état),
# and the cinematic drops players in the execution dimension
execute in {ns}:game run function {ns}:maps/intro_spread

function {ns}:community/game_started

# Increment total games played
execute if score #test_mode {ns}.data matches 1.. run return 1
data modify storage {ns}:main input set value {{id:""}}
data modify storage {ns}:main input.id set from storage {ns}:main current_game
function {ns}:stats/increment_minigame_played with storage {ns}:main input
""")

	# /signals/stop
	write_function(f"{path}/signals/stop", f"""
# Log message
function {ns}:engine/log_message/game_stopped with storage {ns}:main

# Launch stop signal
data modify storage {ns}:main input set value {{id:""}}
data modify storage {ns}:main input.id set from storage {ns}:main current_game
function {ns}:engine/signals/macro_stop with storage {ns}:main input
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/end
""")

	# /signals/tick
	write_function(f"{path}/signals/tick", f"""
# Count real game ticks since the game started (gates the per-second signal, see signals/second)
scoreboard players add #game_ticks {ns}.data 1
execute if score #state {ns}.competitive matches 2 run function {ns}:competitive/points/tick

# Launch tick signal, or the end of the game once the mode started it: its tick no longer runs then
data modify storage {ns}:main input set value {{id:""}}
data modify storage {ns}:main input.id set from storage {ns}:main current_game
execute if score #end_staged {ns}.data matches 1 run return run function {ns}:modes/_common/process_end/stage with storage {ns}:main input
function {ns}:engine/signals/macro_tick with storage {ns}:main input
""")

