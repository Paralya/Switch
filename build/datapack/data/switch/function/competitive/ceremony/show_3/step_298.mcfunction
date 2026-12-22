
#> switch:competitive/ceremony/show_3/step_298
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound entity.villager.celebrate ambient @s ~ ~ ~ 0.35 0.9
scoreboard players add #finale_step switch.data 1

