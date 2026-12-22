
#> switch:competitive/ceremony/show_2/step_72
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.25 0.8909
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 1.778
scoreboard players add #finale_step switch.data 1

