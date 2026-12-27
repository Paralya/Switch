
#> switch:modes/infected/secrets/lost_graveyard/took_ingot
#
# @executed	as @a[tag=!detached,team=switch.temp.human]
#
# @within	switch:modes/infected/secrets/lost_graveyard/_tick [ as @a[tag=!detached,team=switch.temp.human] ]
#

scoreboard players set @s switch.temp.took_ingot 1
execute store result score #ingots switch.data run clear @s iron_ingot 0
execute if score #ingots switch.data matches 2.. run clear @s iron_ingot 1

