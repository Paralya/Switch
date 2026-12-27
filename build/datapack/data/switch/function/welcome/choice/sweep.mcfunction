
#> switch:welcome/choice/sweep
#
# @within	switch:welcome/tick
#

execute as @e[type=!mannequin,tag=switch.welcome.place] at @s unless entity @a[distance=..2] run kill @s
execute if entity @a[scores={switch.welcome=..999}] in minecraft:overworld positioned 0 97 -60 if loaded ~ ~ ~ unless entity @e[type=mannequin,tag=switch.welcome.cast,distance=..1] run function switch:welcome/choice/dress
execute unless entity @a[scores={switch.welcome=..999}] in minecraft:overworld positioned 0 97 -60 run kill @e[type=mannequin,tag=switch.welcome.cast,distance=..1]

