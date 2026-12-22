
#> switch:competitive/ceremony/show_2/step_100
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.5 0.7937
scoreboard players add #finale_step switch.data 1

