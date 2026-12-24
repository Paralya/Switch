
#> switch:competitive/squads/share_gain
#
# @within	switch:competitive/squads/share {objective:"$(objective)"}
#
# @args		objective (string)
#

$scoreboard players operation #gain switch.competitive = @s $(objective)
scoreboard players operation #gain switch.competitive -= @s switch.competitive.shared
scoreboard players operation #group switch.competitive = @s switch.competitive.group
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.competitive.shared += #gain switch.competitive
tag @s add switch.competitive.me
$scoreboard players operation @a[tag=!detached,tag=!switch.competitive.me,predicate=switch:competitive/same_group] $(objective) += #gain switch.competitive
tag @s remove switch.competitive.me

