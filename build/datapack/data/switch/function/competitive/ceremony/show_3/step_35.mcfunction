
#> switch:competitive/ceremony/show_3/step_35
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 105 -2033 1 105 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 104 -2033 -3 104 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[2] run fill 3 103 -2033 5 103 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

