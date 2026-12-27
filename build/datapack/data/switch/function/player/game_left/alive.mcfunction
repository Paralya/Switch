
#> switch:player/game_left/alive
#
# @executed	in minecraft:overworld & positioned 0 69 0
#
# @within	switch:player/game_left/main
#

execute store result score #players_alive switch.data if entity @a[tag=!detached,gamemode=!spectator]
execute if data storage switch:main {current_game:"mlg_a_coudre"} store result score #players_alive switch.data if entity @a[tag=!detached,scores={switch.temp.lives=1..}]
execute if score #players_alive switch.data matches 0 run data remove storage switch:temp game_left

