
#> switch:competitive/ceremony/show_3/step_322
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound item.trident.riptide_1 ambient @s ~ ~ ~ 0.2 0.9
scoreboard players add #finale_step switch.data 1

