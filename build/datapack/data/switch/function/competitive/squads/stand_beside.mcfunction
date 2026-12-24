
#> switch:competitive/squads/stand_beside
#
# @executed	as @a[tag=switch.competitive.uncounted,predicate=switch:competitive/same_group]
#
# @within	switch:competitive/squads/gather_mates [ as @a[tag=switch.competitive.uncounted,predicate=switch:competitive/same_group] ]
#

tag @s remove switch.competitive.uncounted
execute positioned ~1 ~ ~0 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
execute positioned ~-1 ~ ~0 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
execute positioned ~0 ~ ~1 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
execute positioned ~0 ~ ~-1 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
execute positioned ~1 ~ ~1 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
execute positioned ~-1 ~ ~-1 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
execute positioned ~1 ~ ~-1 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
execute positioned ~-1 ~ ~1 if block ~ ~ ~ air if block ~ ~1 ~ air unless block ~ ~-1 ~ air unless entity @a[distance=..0.7] run return run tp @s ~ ~ ~
tp @s ~ ~ ~

