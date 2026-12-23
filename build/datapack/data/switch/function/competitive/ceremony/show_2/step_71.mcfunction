
#> switch:competitive/ceremony/show_2/step_71
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 117 -2033 1 117 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 116 -2033 -3 116 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

