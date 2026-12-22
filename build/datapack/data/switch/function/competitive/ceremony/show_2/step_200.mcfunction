
#> switch:competitive/ceremony/show_2/step_200
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @e[tag=switch.finale.beam] run data modify entity @s teleport_duration set value 24
scoreboard players add #finale_step switch.data 1

