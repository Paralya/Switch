
#> switch:competitive/ceremony/show_3/step_45
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 107 -2033 1 107 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 106 -2033 -3 106 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[2] run fill 3 105 -2033 5 105 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

