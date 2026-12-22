
#> switch:competitive/ceremony/show_2/step_14
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.5 1.0
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.didgeridoo ambient @s ~ ~ ~ 0.8 0.7071
scoreboard players add #finale_step switch.data 1

