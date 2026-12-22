
#> switch:competitive/ceremony/show_1/step_201
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound entity.villager.celebrate ambient @s ~ ~ ~ 0.35 1.25
scoreboard players add #finale_step switch.data 1

