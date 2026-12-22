
#> switch:competitive/ceremony/show_1/step_304
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound entity.villager.celebrate ambient @s ~ ~ ~ 0.35 1.15
scoreboard players add #finale_step switch.data 1

