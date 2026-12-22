
#> switch:competitive/ceremony/show_3/step_265
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.5 0.5946
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 0.4 0.5
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.35 1.7818
scoreboard players add #finale_step switch.data 1

