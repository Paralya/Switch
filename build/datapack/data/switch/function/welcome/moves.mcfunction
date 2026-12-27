
#> switch:welcome/moves
#
# @within	switch:welcome/tick 1t [ scheduled ]
#

execute store result score #welcome_moving switch.data if entity @a[scores={switch.welcome=1000..1818}]
execute if score #welcome_moving switch.data matches 1.. run gamerule minecraft:spectators_generate_chunks false

