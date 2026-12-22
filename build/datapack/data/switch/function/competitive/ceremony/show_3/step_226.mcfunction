
#> switch:competitive/ceremony/show_3/step_226
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.25 0.9439
scoreboard players add #finale_step switch.data 1

