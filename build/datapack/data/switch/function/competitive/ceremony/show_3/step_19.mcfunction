
#> switch:competitive/ceremony/show_3/step_19
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.5 0.7071
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.didgeridoo ambient @s ~ ~ ~ 0.8 0.6674
scoreboard players add #finale_step switch.data 1

