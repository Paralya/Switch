
#> switch:player/game_left/clock
#
# @executed	in minecraft:overworld & positioned 0 69 0
#
# @within	switch:player/game_left/main
#

scoreboard players operation #secs_left switch.data = #remaining_time switch.data
execute if data storage switch:main {current_game:"snowball_painter"} run scoreboard players operation #secs_left switch.data /= #20 switch.data
execute if data storage switch:main {current_game:"_coupdetat"} run scoreboard players operation #secs_left switch.data /= #20 switch.data
execute if data storage switch:main {current_game:"build_battle"} run function switch:player/game_left/build_battle

scoreboard players operation #mins_left switch.data = #secs_left switch.data
scoreboard players operation #mins_left switch.data /= #60 switch.data
scoreboard players operation #secs_left switch.data %= #60 switch.data
data modify storage switch:temp time_left set value [{"score":{"name":"#mins_left","objective":"switch.data"}},"m",{"score":{"name":"#secs_left","objective":"switch.data"}},"s"]
execute if score #secs_left switch.data matches ..9 run data modify storage switch:temp time_left[1] set value "m0"
execute if score #mins_left switch.data matches 0 run data modify storage switch:temp time_left set value [{"score":{"name":"#secs_left","objective":"switch.data"}},"s"]

