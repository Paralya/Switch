
#> switch:modes/snowball_painter/impact/advance
#
# @executed	as @e[type=marker,tag=switch.marker,predicate=!switch:has_vehicle,sort=random] & at @s
#
# @within	switch:modes/snowball_painter/impact/aim
#			switch:modes/snowball_painter/impact/advance [ positioned ^ ^ ^0.1 ]
#

execute if block ^ ^ ^0.1 #switch:snowball_painter run return run tp @s ~ ~ ~
scoreboard players remove #steps switch.data 1
execute if score #steps switch.data matches 1.. positioned ^ ^ ^0.1 run function switch:modes/snowball_painter/impact/advance

