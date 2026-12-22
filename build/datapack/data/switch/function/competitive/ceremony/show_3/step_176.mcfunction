
#> switch:competitive/ceremony/show_3/step_176
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound item.trident.riptide_2 ambient @s ~ ~ ~ 0.35 0.6
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.end_portal_frame.fill ambient @s ~ ~ ~ 1 0.5
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.4 0.8909
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.6 0.8909
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 0.45 0.5
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 0.3 0.8
scoreboard players add #finale_step switch.data 1

