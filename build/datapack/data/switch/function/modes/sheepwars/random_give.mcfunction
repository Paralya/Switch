
#> switch:modes/sheepwars/random_give
#
# @executed	as @a[tag=!detached,gamemode=!spectator]
#
# @within	switch:modes/sheepwars/second [ as @a[tag=!detached,gamemode=!spectator] ]
#

# More Sheep kit: a chance out of five to give two sheeps, and one more for each upgrade
scoreboard players set #number_of_drops sheepwars.data 1
execute if score @s switch.sheepwars.chosen_kit matches 4 store result score #random switch.data run random value 0..4
execute if score @s switch.sheepwars.chosen_kit matches 4 if score #random switch.data <= @s switch.sheepwars.kit_more_sheep run scoreboard players set #number_of_drops sheepwars.data 2

# Give sheep + playsound
execute at @s run function sheepwars:utils/random_give
execute at @s run playsound entity.sheep.ambient ambient @s

