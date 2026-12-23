
#> switch:competitive/stalls/line/main
#
# @executed	as @a[tag=!detached,scores={switch.competitive.looked_at=1..}]
#
# @within	switch:competitive/stalls/tick [ as @a[tag=!detached,scores={switch.competitive.looked_at=1..}] ]
#			switch:competitive/stalls/look
#

execute unless score #state switch.competitive matches 2 run return run function switch:competitive/shop/not_open
execute unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/shop/no_group
function switch:competitive/topaz/read
function switch:competitive/shop/prices/see
execute if score @s switch.competitive.looked_at matches 31 run return run function switch:competitive/stalls/line/point
execute if score @s switch.competitive.looked_at matches 33 run return run function switch:competitive/stalls/line/double
execute if score @s switch.competitive.looked_at matches 34 run return run function switch:competitive/stalls/line/triple
execute if score @s switch.competitive.looked_at matches 37 run return run function switch:competitive/stalls/line/gift
execute if score @s switch.competitive.looked_at matches 32 run return run function switch:competitive/stalls/line/curse
execute if score @s switch.competitive.looked_at matches 35 run return run function switch:competitive/stalls/line/boost
execute if score @s switch.competitive.looked_at matches 36 run return run function switch:competitive/stalls/line/halve
execute if score @s switch.competitive.looked_at matches 39 run return run function switch:competitive/stalls/line/objects

