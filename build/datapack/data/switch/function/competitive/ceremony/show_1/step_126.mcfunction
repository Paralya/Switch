
#> switch:competitive/ceremony/show_1/step_126
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.5 1.1225
scoreboard players add #finale_step switch.data 1

