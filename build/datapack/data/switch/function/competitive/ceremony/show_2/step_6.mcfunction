
#> switch:competitive/ceremony/show_2/step_6
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound item.elytra.flying ambient @s ~ ~ ~ 0.18 0.5
scoreboard players add #finale_step switch.data 1

