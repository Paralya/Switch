
#> switch:competitive/ceremony/show_2/step_3
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/seat
execute in switch:competitive run function switch:competitive/ceremony/stage/build

scoreboard players add #finale_step switch.data 1

