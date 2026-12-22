
#> switch:competitive/topaz/price
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/topaz/read
#			switch:competitive/topaz/convert_point
#

# 1, 2, 4, 8, 12, 16, then 4 more each time
scoreboard players operation #price switch.competitive = #bought switch.competitive
execute if score #bought switch.competitive matches ..1 run return run scoreboard players add #price switch.competitive 1
scoreboard players remove #price switch.competitive 1
scoreboard players operation #price switch.competitive *= #4 switch.data

