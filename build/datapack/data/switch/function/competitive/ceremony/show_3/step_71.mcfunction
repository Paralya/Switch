
#> switch:competitive/ceremony/show_3/step_71
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 111 -2033 1 111 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 110 -2033 -3 110 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[2] run fill 3 109 -2033 5 109 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

