
#> switch:competitive/ceremony/show_1/step_131
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @e[tag=switch.finale.beam] run data modify entity @s teleport_duration set value 24
scoreboard players add #finale_step switch.data 1

