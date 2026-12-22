
#> switch:competitive/ceremony/show_3/step_339
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound entity.villager.celebrate ambient @s ~ ~ ~ 0.35 1.25
scoreboard players add #finale_step switch.data 1

