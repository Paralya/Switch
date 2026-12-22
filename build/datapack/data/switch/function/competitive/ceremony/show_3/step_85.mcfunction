
#> switch:competitive/ceremony/show_3/step_85
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.glass.break ambient @s ~ ~ ~ 0.45 0.6
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.glass.break ambient @s ~ ~ ~ 0.3 1
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.amethyst_cluster.break ambient @s ~ ~ ~ 0.35 0.7
execute as @a[tag=switch.competitive.viewer] at @s run playsound entity.generic.explode ambient @s ~ ~ ~ 0.2 1.2
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 0.7071
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 0.8909
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.0595
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.21 1.4142
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.45 0.7071
scoreboard players add #finale_step switch.data 1

