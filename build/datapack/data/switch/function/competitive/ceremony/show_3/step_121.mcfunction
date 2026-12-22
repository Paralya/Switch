
#> switch:competitive/ceremony/show_3/step_121
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 1.289
scoreboard players add #finale_step switch.data 1

