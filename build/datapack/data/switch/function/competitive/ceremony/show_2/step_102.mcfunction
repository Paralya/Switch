
#> switch:competitive/ceremony/show_2/step_102
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.45 0.7937
scoreboard players add #finale_step switch.data 1

