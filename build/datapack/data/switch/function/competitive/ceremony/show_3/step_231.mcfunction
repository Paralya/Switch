
#> switch:competitive/ceremony/show_3/step_231
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.heavy_core.place ambient @s ~ ~ ~ 0.8 0.5
execute as @a[tag=switch.competitive.viewer] at @s run playsound block.anvil.land ambient @s ~ ~ ~ 0.28 0.5
scoreboard players add #finale_step switch.data 1

