
#> switch:competitive/ceremony/show_2/step_165
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] at @s run playsound block.beacon.power_select ambient @s ~ ~ ~ 0.35 0.8
scoreboard players add #finale_step switch.data 1

