
#> switch:competitive/ceremony/show_1/step_42
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.4 1.4142
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 1.075
scoreboard players add #finale_step switch.data 1

