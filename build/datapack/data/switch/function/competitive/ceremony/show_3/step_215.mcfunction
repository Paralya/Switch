
#> switch:competitive/ceremony/show_3/step_215
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.4 1.1892
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.6 0.5946
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 0.45 0.5
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 1.664
scoreboard players add #finale_step switch.data 1

