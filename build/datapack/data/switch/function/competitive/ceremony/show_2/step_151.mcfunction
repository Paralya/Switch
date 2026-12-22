
#> switch:competitive/ceremony/show_2/step_151
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.25 0.7937
scoreboard players add #finale_step switch.data 1

