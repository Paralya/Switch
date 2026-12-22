
#> switch:competitive/ceremony/show_3/step_97
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.5 1.4142
scoreboard players add #finale_step switch.data 1

