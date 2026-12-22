
#> switch:competitive/banners/tick
#
# @within	switch:competitive/tick
#

execute as @a[tag=switch.competitive.moved] run function switch:competitive/banners/read_click
execute as @a[tag=switch.competitive.moved] at @s run function switch:competitive/banners/answer

