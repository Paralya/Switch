
#> switch:competitive/ceremony/show_2/step_16
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.amethyst_block.resonate ambient @s ~ ~ ~ 1 0.5
scoreboard players add #finale_step switch.data 1

