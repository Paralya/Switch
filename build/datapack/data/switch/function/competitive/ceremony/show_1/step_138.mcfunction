
#> switch:competitive/ceremony/show_1/step_138
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.17 0.7492
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.17 0.8909
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.17 1.1225
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.17 1.4983
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.5 0.7492
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 0.4 0.5
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.35 1.4983
scoreboard players add #finale_step switch.data 1

