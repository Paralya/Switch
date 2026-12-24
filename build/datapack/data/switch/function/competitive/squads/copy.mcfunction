
#> switch:competitive/squads/copy
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:modes/snowball_painter/define_color {objective:"switch.temp.color"}
#
# @args		objective (string)
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
$scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] $(objective) = @s $(objective)

