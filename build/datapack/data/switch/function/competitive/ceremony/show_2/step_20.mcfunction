
#> switch:competitive/ceremony/show_2/step_20
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.5 1.0595
scoreboard players add #finale_step switch.data 1

