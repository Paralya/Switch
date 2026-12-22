
#> switch:competitive/ceremony/show_2/step_187
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 0.8909
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.1225
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.3348
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.7818
scoreboard players add #finale_step switch.data 1

