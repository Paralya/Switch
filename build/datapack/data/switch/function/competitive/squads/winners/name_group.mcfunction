
#> switch:competitive/squads/winners/name_group
#
# @executed	as @a[tag=switch.competitive.uncounted]
#
# @within	switch:competitive/squads/winners/main [ as @a[tag=switch.competitive.uncounted] ]
#

execute unless entity @s[tag=switch.competitive.uncounted] run return 0
execute store result storage switch:competitive temp.group int 1 run scoreboard players operation #group switch.competitive = @s switch.competitive.group
tag @a[tag=switch.competitive.uncounted,predicate=switch:competitive/same_group] remove switch.competitive.uncounted
function switch:competitive/squads/winners/append with storage switch:competitive temp

