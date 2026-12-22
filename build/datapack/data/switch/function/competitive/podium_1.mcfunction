
#> switch:competitive/podium_1
#
# @executed	as @a[tag=!detached,scores={switch.competitive.place=1}] & in switch:competitive
#
# @within	switch:competitive/results [ as @a[tag=!detached,scores={switch.competitive.place=1}] & in switch:competitive ]
#

execute positioned -0.1 105 -31.5 unless entity @a[scores={switch.competitive.place=1},distance=..0.3] run return run tp @s ~ ~ ~ 0 0
execute positioned 1.1 105 -31.5 unless entity @a[scores={switch.competitive.place=1},distance=..0.3] run return run tp @s ~ ~ ~ 0 0
execute positioned 0.5 105 -30.6 unless entity @a[scores={switch.competitive.place=1},distance=..0.3] run return run tp @s ~ ~ ~ 0 0
execute positioned -0.7 105 -30.6 unless entity @a[scores={switch.competitive.place=1},distance=..0.3] run return run tp @s ~ ~ ~ 0 0
execute positioned 1.7 105 -30.6 unless entity @a[scores={switch.competitive.place=1},distance=..0.3] run return run tp @s ~ ~ ~ 0 0
execute positioned 0.5 105 -32.4 unless entity @a[scores={switch.competitive.place=1},distance=..0.3] run return run tp @s ~ ~ ~ 0 0

