
#> switch:player/game_left/main
#
# @executed	in minecraft:overworld & positioned 0 69 0
#
# @within	switch:player/detached_action_bar with storage switch:main
#
# @args		current_game (unknown)
#

data remove storage switch:temp game_left
$data modify storage switch:temp game_left set from storage switch:main minigames[{id:"$(current_game)"}].ends_by
execute if data storage switch:main {current_game:"_coupdetat"} run data modify storage switch:temp game_left set value "clock"
execute if score #process_end switch.data matches 1.. run data modify storage switch:temp game_left set value "over"

execute if data storage switch:temp {game_left:"elimination"} run function switch:player/game_left/alive
execute if data storage switch:temp {game_left:"clock"} run function switch:player/game_left/clock

# Dé à Coudre counts its rounds down
execute if data storage switch:temp {game_left:"rounds"} run scoreboard players operation #round switch.data = #max_rounds switch.data
execute if data storage switch:temp {game_left:"rounds"} run scoreboard players operation #round switch.data -= #rounds switch.data
execute if data storage switch:temp {game_left:"rounds"} run scoreboard players add #round switch.data 1

