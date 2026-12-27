
#> switch:modes/sheepwars/random_kit
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/sheepwars/team_and_give
#

execute store result score #random switch.data run random value 1..6
scoreboard players operation @s switch.sheepwars.kit += #random switch.data
execute if score @s switch.sheepwars.kit matches 8.. run scoreboard players remove @s switch.sheepwars.kit 7

