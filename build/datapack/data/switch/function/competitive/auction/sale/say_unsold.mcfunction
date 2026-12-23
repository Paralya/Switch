
#> switch:competitive/auction/sale/say_unsold
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/auction/sale/start_unsold [ as @a[tag=!detached] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Aucune offre, il reviendra plus tard", "color": "#FFA600"}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "No bid, it will come back later", "color": "#FFA600"}

