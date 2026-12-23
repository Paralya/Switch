
#> switch:competitive/stalls/lift/main
#
# @within	switch:competitive/stalls/tick
#

execute if score #lift_point switch.competitive matches 2 if entity @a[tag=!detached,scores={switch.competitive.looked_at=31}] run function switch:competitive/stalls/lift/move {key:point,height:0.02,level:3}
execute if score #lift_point switch.competitive matches 1 if entity @a[tag=!detached,scores={switch.competitive.looked_at=31}] run function switch:competitive/stalls/lift/move {key:point,height:0.05,level:2}
execute if score #lift_point switch.competitive matches 0 if entity @a[tag=!detached,scores={switch.competitive.looked_at=31}] run function switch:competitive/stalls/lift/move {key:point,height:0.09,level:1}
execute if score #lift_point switch.competitive matches 1 unless entity @a[tag=!detached,scores={switch.competitive.looked_at=31}] run function switch:competitive/stalls/lift/move {key:point,height:-0.09,level:0}
execute if score #lift_point switch.competitive matches 2 unless entity @a[tag=!detached,scores={switch.competitive.looked_at=31}] run function switch:competitive/stalls/lift/move {key:point,height:-0.05,level:1}
execute if score #lift_point switch.competitive matches 3 unless entity @a[tag=!detached,scores={switch.competitive.looked_at=31}] run function switch:competitive/stalls/lift/move {key:point,height:-0.02,level:2}
execute if score #lift_objects switch.competitive matches 2 if entity @a[tag=!detached,scores={switch.competitive.looked_at=39}] run function switch:competitive/stalls/lift/move {key:objects,height:0.02,level:3}
execute if score #lift_objects switch.competitive matches 1 if entity @a[tag=!detached,scores={switch.competitive.looked_at=39}] run function switch:competitive/stalls/lift/move {key:objects,height:0.05,level:2}
execute if score #lift_objects switch.competitive matches 0 if entity @a[tag=!detached,scores={switch.competitive.looked_at=39}] run function switch:competitive/stalls/lift/move {key:objects,height:0.09,level:1}
execute if score #lift_objects switch.competitive matches 1 unless entity @a[tag=!detached,scores={switch.competitive.looked_at=39}] run function switch:competitive/stalls/lift/move {key:objects,height:-0.09,level:0}
execute if score #lift_objects switch.competitive matches 2 unless entity @a[tag=!detached,scores={switch.competitive.looked_at=39}] run function switch:competitive/stalls/lift/move {key:objects,height:-0.05,level:1}
execute if score #lift_objects switch.competitive matches 3 unless entity @a[tag=!detached,scores={switch.competitive.looked_at=39}] run function switch:competitive/stalls/lift/move {key:objects,height:-0.02,level:2}

