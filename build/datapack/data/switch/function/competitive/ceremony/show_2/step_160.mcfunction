
#> switch:competitive/ceremony/show_2/step_160
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.25 1.0595
scoreboard players add #finale_step switch.data 1

