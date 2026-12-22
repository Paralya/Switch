
#> switch:competitive/ceremony/show_1/step_3
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/seat
execute in switch:competitive run function switch:competitive/ceremony/stage/build

scoreboard players add #finale_step switch.data 1

