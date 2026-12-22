
#> switch:competitive/ceremony/show_3/step_62
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.25 0.7937
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 1.726
scoreboard players add #finale_step switch.data 1

