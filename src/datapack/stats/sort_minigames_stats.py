# Imports
from stewbeet import Mem, write_function


def write_sort_minigames_stats() -> None:
	""" Write the async sort of the per-minigame played and wins leaderboards. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:stats"

	# /sort_minigames_stats/update_and_remove (macro: apply one minigame update from $(id), then pop it off sms_copy; shared head of the sync loop_minigame and the async loop_minigame_macro)
	write_function(f"{path}/sort_minigames_stats/update_and_remove", f"""
# Update the minigame
$data modify storage {ns}:main input set value {{id:"$(id)"}}
function {ns}:stats/sort_minigames_stats/update_minigame with storage {ns}:main input

# Go next minigame
data remove storage {ns}:main sms_copy[0]
""")

	# /sort_minigames_stats/async/loop_minigame_macro
	write_function(f"{path}/sort_minigames_stats/async/loop_minigame_macro", f"""
function {ns}:stats/sort_minigames_stats/update_and_remove with storage {ns}:main sms_copy[0]
execute if data storage {ns}:main sms_copy[0] run schedule function {ns}:stats/sort_minigames_stats/async/loop_minigame_no_macro 1t replace
""")

	# /sort_minigames_stats/async/loop_minigame_no_macro
	write_function(f"{path}/sort_minigames_stats/async/loop_minigame_no_macro", f"""
function {ns}:stats/sort_minigames_stats/async/loop_minigame_macro with storage {ns}:main sms_copy[0]
""")

	# /sort_minigames_stats/async/main
	write_function(f"{path}/sort_minigames_stats/async/main", f"""
# For each minigame
data modify storage {ns}:main sms_copy set from storage {ns}:main minigames
execute if data storage {ns}:main sms_copy[0] run schedule function {ns}:stats/sort_minigames_stats/async/loop_minigame_no_macro 1t replace
""")

	# /sort_minigames_stats/loop_minigame
	write_function(f"{path}/sort_minigames_stats/loop_minigame", f"""
function {ns}:stats/sort_minigames_stats/update_and_remove with storage {ns}:main sms_copy[0]
execute if data storage {ns}:main sms_copy[0] run function {ns}:stats/sort_minigames_stats/loop_minigame with storage {ns}:main sms_copy[0]
""")

	# /sort_minigames_stats/main
	write_function(f"{path}/sort_minigames_stats/main", f"""
# For each minigame
data modify storage {ns}:main sms_copy set from storage {ns}:main minigames
execute if data storage {ns}:main sms_copy[0] run function {ns}:stats/sort_minigames_stats/loop_minigame with storage {ns}:main sms_copy[0]
""")

	# /sort_minigames_stats/update_minigame
	write_function(f"{path}/sort_minigames_stats/update_minigame", f"""
## Storage Format: {ns}:stats all.modes = {{pitch_creep:{{total_games:0,played:[],wins:[]}}, minigolf:{{...}}, ...}}
# Sort in descending order the played array
$data modify storage {ns}:temp list set from storage {ns}:stats all.modes.$(id).played
function {ns}:utils/list/desc/sort
$data modify storage {ns}:stats all.modes.$(id).played set from storage {ns}:temp list

# Sort in descending order the wins array
$data modify storage {ns}:temp list set from storage {ns}:stats all.modes.$(id).wins
function {ns}:utils/list/desc/sort
$data modify storage {ns}:stats all.modes.$(id).wins set from storage {ns}:temp list

# Sort in descending order the played_win_ratio array
$data modify storage {ns}:temp list set from storage {ns}:stats all.modes.$(id).played_win_ratio
function {ns}:utils/list/desc/sort
$data modify storage {ns}:stats all.modes.$(id).played_win_ratio set from storage {ns}:temp list

# Check if a player have a number of played games superior to the total games played
scoreboard players set #max_played {ns}.data 0
scoreboard players set #total_games {ns}.data 0
$execute store result score #total_games {ns}.data run data get storage {ns}:stats all.modes.$(id).total_games
$execute store result score #max_played {ns}.data run data get storage {ns}:stats all.modes.$(id).played[0].value
$execute if score #max_played {ns}.data > #total_games {ns}.data store result storage {ns}:stats all.modes.$(id).total_games int 1 run scoreboard players get #max_played {ns}.data
""")

