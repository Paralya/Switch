
#> switch:competitive/ceremony/show_2/step_34
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 105 -33 1 105 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 104 -33 -3 104 -31 blue_ice
scoreboard players add #finale_step switch.data 1

