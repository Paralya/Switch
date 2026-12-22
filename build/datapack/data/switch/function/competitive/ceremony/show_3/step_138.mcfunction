
#> switch:competitive/ceremony/show_3/step_138
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.4 0.6674
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.6 0.6674
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 0.45 0.5
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.25 0.7937
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 1.717
scoreboard players add #finale_step switch.data 1

