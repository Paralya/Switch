""" What is left of the running game, for the action bar of the lobby. """
# Imports
from stewbeet import Mem, write_function


# Functions
def write_game_left() -> None:
	""" Write `player/game_left/main`, run with storage `{ns}:main`.

	It leaves in storage `{ns}:temp game_left` what to show: "elimination", "clock", "rounds", "over", or nothing when none applies.
	The figures go in #players_alive, #round and `{ns}:temp time_left`.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:player/game_left"

	# /game_left/main (the coup d'État is not in the catalogue)
	write_function(f"{path}/main", f"""
data remove storage {ns}:temp game_left
$data modify storage {ns}:temp game_left set from storage {ns}:main minigames[{{id:"$(current_game)"}}].ends_by
execute if data storage {ns}:main {{current_game:"_coupdetat"}} run data modify storage {ns}:temp game_left set value "clock"
execute if score #process_end {ns}.data matches 1.. run data modify storage {ns}:temp game_left set value "over"

execute if data storage {ns}:temp {{game_left:"elimination"}} run function {path}/alive
execute if data storage {ns}:temp {{game_left:"clock"}} run function {path}/clock

# Dé à Coudre counts its rounds down
execute if data storage {ns}:temp {{game_left:"rounds"}} run scoreboard players operation #round {ns}.data = #max_rounds {ns}.data
execute if data storage {ns}:temp {{game_left:"rounds"}} run scoreboard players operation #round {ns}.data -= #rounds {ns}.data
execute if data storage {ns}:temp {{game_left:"rounds"}} run scoreboard players add #round {ns}.data 1
""")

	# /game_left/alive (everyone is a spectator while the map is shown, and all but one during a MLG à Coudre)
	write_function(f"{path}/alive", f"""
execute store result score #players_alive {ns}.data if entity @a[tag=!detached,gamemode=!spectator]
execute if data storage {ns}:main {{current_game:"mlg_a_coudre"}} store result score #players_alive {ns}.data if entity @a[tag=!detached,scores={{{ns}.temp.lives=1..}}]
execute if score #players_alive {ns}.data matches 0 run data remove storage {ns}:temp game_left
""")

	# /game_left/clock (Snowball Painter and the coup d'État count in ticks)
	write_function(f"{path}/clock", f"""
scoreboard players operation #secs_left {ns}.data = #remaining_time {ns}.data
execute if data storage {ns}:main {{current_game:"snowball_painter"}} run scoreboard players operation #secs_left {ns}.data /= #20 {ns}.data
execute if data storage {ns}:main {{current_game:"_coupdetat"}} run scoreboard players operation #secs_left {ns}.data /= #20 {ns}.data
execute if data storage {ns}:main {{current_game:"build_battle"}} run function {path}/build_battle

scoreboard players operation #mins_left {ns}.data = #secs_left {ns}.data
scoreboard players operation #mins_left {ns}.data /= #60 {ns}.data
scoreboard players operation #secs_left {ns}.data %= #60 {ns}.data
data modify storage {ns}:temp time_left set value [{{"score":{{"name":"#mins_left","objective":"{ns}.data"}}}},"m",{{"score":{{"name":"#secs_left","objective":"{ns}.data"}}}},"s"]
execute if score #secs_left {ns}.data matches ..9 run data modify storage {ns}:temp time_left[1] set value "m0"
execute if score #mins_left {ns}.data matches 0 run data modify storage {ns}:temp time_left set value [{{"score":{{"name":"#secs_left","objective":"{ns}.data"}}}},"s"]
""")

	# /game_left/build_battle (theme vote, 300 seconds to build, then 11 seconds to rate each build)
	write_function(f"{path}/build_battle", f"""
execute if score #build_battle_state {ns}.data matches 0 run scoreboard players set #secs_left {ns}.data 300
execute if score #build_battle_state {ns}.data matches 0 run scoreboard players operation #secs_left {ns}.data -= #build_battle_seconds {ns}.data

execute if score #build_battle_state {ns}.data matches ..1 store result score #to_rate {ns}.data if entity @a[scores={{{ns}.temp.id=0..}}]
execute if score #build_battle_state {ns}.data matches 2 store result score #to_rate {ns}.data if entity @a[scores={{{ns}.temp.to_rate=1}}]
scoreboard players operation #to_rate {ns}.data *= #11 {ns}.data
scoreboard players operation #secs_left {ns}.data += #to_rate {ns}.data
""")

