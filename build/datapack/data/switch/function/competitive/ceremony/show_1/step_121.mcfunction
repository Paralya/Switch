
#> switch:competitive/ceremony/show_1/step_121
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.45 0.8909
scoreboard players add #finale_step switch.data 1

