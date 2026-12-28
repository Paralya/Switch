""" The second choice, when the vote picks a group of games or a game with variants. """
# Imports
from stewbeet import Mem, write_function


# Functions
def write_group() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:engine"

	# /launch_game/resolve_group
	write_function(f"{path}/launch_game/resolve_group", f"""
# The winning option is a group: remember it and fetch its games
data modify storage {ns}:main current_group set from storage {ns}:main current_game
scoreboard players operation #group_index {ns}.data = #game_1 {ns}.data
function {ns}:engine/launch_game/resolve_group_macro with storage {ns}:main

# Keep only the games matching the current player count
scoreboard players set #player_count {ns}.data 0
execute store result score #player_count {ns}.data if entity @a[tag=!detached]
data modify storage {ns}:main group_pool_filtered set value []
execute if data storage {ns}:main group_pool[0] run function {ns}:engine/launch_game/filter_pool with storage {ns}:main group_pool[0]

# Safety: if no game matches the player count, keep them all
execute unless data storage {ns}:main group_pool_filtered[0] run data modify storage {ns}:main group_pool_filtered set from storage {ns}:main groups_games_copy

# If several games remain, start a second vote between them, else launch the only game
execute store result score #pool_size {ns}.data if data storage {ns}:main group_pool_filtered[]
execute if score #pool_size {ns}.data matches 2.. run return run function {ns}:engine/voting_time/group_vote
data modify storage {ns}:main current_game set from storage {ns}:main group_pool_filtered[0].id
data modify storage {ns}:main current_game_name set from storage {ns}:main group_pool_filtered[0].name_fr
data modify storage {ns}:main current_variant set from storage {ns}:main group_pool_filtered[0].variant
function {ns}:engine/launch_game/transition
""")

	# /launch_game/resolve_group_macro
	write_function(f"{path}/launch_game/resolve_group_macro", f"""
$data modify storage {ns}:main current_group_name set from storage {ns}:main groups[{{id:"$(current_group)"}}].name_fr
$data modify storage {ns}:main group_pool set from storage {ns}:main groups_games.$(current_group)
data modify storage {ns}:main groups_games_copy set from storage {ns}:main group_pool
""")

	# /launch_game/filter_pool
	write_function(f"{path}/launch_game/filter_pool", f"""
# Keep the game if the player count fits its bounds (max_players -1 = no limit)
scoreboard players set #keep {ns}.data 1
$scoreboard players set #pool_min {ns}.data $(min_players)
$scoreboard players set #pool_max {ns}.data $(max_players)
execute if score #player_count {ns}.data < #pool_min {ns}.data run scoreboard players set #keep {ns}.data 0
execute unless score #pool_max {ns}.data matches -1 if score #player_count {ns}.data > #pool_max {ns}.data run scoreboard players set #keep {ns}.data 0
execute if score #keep {ns}.data matches 1 run data modify storage {ns}:main group_pool_filtered append from storage {ns}:main group_pool[0]

# Continue loop until the list is empty
data remove storage {ns}:main group_pool[0]
execute if data storage {ns}:main group_pool[0] run function {ns}:engine/launch_game/filter_pool with storage {ns}:main group_pool[0]
""")

