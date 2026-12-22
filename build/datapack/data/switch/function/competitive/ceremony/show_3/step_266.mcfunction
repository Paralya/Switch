
#> switch:competitive/ceremony/show_3/step_266
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.5 0.8909
scoreboard players add #finale_step switch.data 1

