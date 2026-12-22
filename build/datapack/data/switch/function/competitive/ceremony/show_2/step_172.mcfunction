
#> switch:competitive/ceremony/show_2/step_172
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.amethyst_cluster.place ambient @s ~ ~ ~ 0.8 0.6
execute as @a[tag=switch.competitive.viewer] at @s run playsound entity.turtle.egg_crack ambient @s ~ ~ ~ 1 0.75
scoreboard players add #finale_step switch.data 1

