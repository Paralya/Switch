
#> switch:competitive/ceremony/show_1/step_184
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound item.trident.riptide_1 ambient @s ~ ~ ~ 0.2 0.9
scoreboard players add #finale_step switch.data 1

