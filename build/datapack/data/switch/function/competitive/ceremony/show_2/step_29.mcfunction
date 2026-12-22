
#> switch:competitive/ceremony/show_2/step_29
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 0.861
scoreboard players add #finale_step switch.data 1

