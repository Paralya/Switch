
#> switch:competitive/ceremony/show_2/step_159
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.4 1.3348
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.25 0.9439
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 1.861
scoreboard players add #finale_step switch.data 1

