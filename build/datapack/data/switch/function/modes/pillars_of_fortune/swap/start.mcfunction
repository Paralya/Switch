
#> switch:modes/pillars_of_fortune/swap/start
#
# @within	switch:modes/pillars_of_fortune/second
#

# Everyone but the players falling, on foot or with their mount (a happy ghast flies)
tag @a[tag=!detached,gamemode=survival] add switch.to_swap
execute as @a[tag=switch.to_swap,predicate=!switch:has_vehicle] at @s if block ~ ~-0.1 ~ air run tag @s remove switch.to_swap
execute as @a[tag=switch.to_swap,predicate=switch:has_vehicle] on vehicle unless entity @s[type=happy_ghast] at @s if block ~ ~-0.1 ~ air on passengers run tag @s remove switch.to_swap

execute if entity @a[tag=switch.to_swap] run function switch:modes/pillars_of_fortune/swap/main

