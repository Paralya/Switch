
#> switch:modes/snowball_painter/define_color
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:modes/snowball_painter/start [ as @a[tag=!detached,sort=random] ]
#

execute if score @s switch.temp.color matches 0.. run return 0
scoreboard players operation @s switch.temp.color = #position switch.data
scoreboard players add #position switch.data 1
execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/copy {objective:"switch.temp.color"}

