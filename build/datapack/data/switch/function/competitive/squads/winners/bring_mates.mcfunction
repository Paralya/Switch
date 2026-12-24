
#> switch:competitive/squads/winners/bring_mates
#
# @executed	as @a[tag=!...]
#
# @within	switch:competitive/squads/winners/main [ as @a[tag=!...] ]
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute as @a[tag=!detached,tag=!switch.end_winner,predicate=switch:competitive/same_group] at @s run function switch:engine/add_win

