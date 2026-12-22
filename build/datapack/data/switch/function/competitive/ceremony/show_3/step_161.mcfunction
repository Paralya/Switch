
#> switch:competitive/ceremony/show_3/step_161
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.glass.break ambient @s ~ ~ ~ 0.45 0.6
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.glass.break ambient @s ~ ~ ~ 0.3 1
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.amethyst_cluster.break ambient @s ~ ~ ~ 0.35 0.7
execute as @a[tag=switch.competitive.viewer] at @s run playsound entity.generic.explode ambient @s ~ ~ ~ 0.2 1.2
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 0.7937
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.0
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.1892
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.5874
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.45 0.7937
scoreboard players add #finale_step switch.data 1

