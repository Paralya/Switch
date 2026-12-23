
#> switch:competitive/stalls/papers/main
#
# @within	switch:competitive/stalls/tick
#

execute unless score #shop_double_active switch.data matches 1 if entity @a[tag=!detached,scores={switch.competitive.looked_at=33}] run function switch:competitive/stalls/papers/double/start
execute if score #shop_double_active switch.data matches 1 in switch:game run function switch:competitive/stalls/papers/double/tick
execute unless score #shop_triple_active switch.data matches 1 if entity @a[tag=!detached,scores={switch.competitive.looked_at=34}] run function switch:competitive/stalls/papers/triple/start
execute if score #shop_triple_active switch.data matches 1 in switch:game run function switch:competitive/stalls/papers/triple/tick
execute unless score #shop_boost_active switch.data matches 1 if entity @a[tag=!detached,scores={switch.competitive.looked_at=35}] run function switch:competitive/stalls/papers/boost/start
execute if score #shop_boost_active switch.data matches 1 in switch:game run function switch:competitive/stalls/papers/boost/tick
execute unless score #shop_halve_active switch.data matches 1 if entity @a[tag=!detached,scores={switch.competitive.looked_at=36}] run function switch:competitive/stalls/papers/halve/start
execute if score #shop_halve_active switch.data matches 1 in switch:game run function switch:competitive/stalls/papers/halve/tick

