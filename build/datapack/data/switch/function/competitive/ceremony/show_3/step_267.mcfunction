
#> switch:competitive/ceremony/show_3/step_267
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.35 1.4983
scoreboard players add #finale_step switch.data 1

